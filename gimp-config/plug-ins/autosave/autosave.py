#!/usr/bin/env python3
# Autosave for GIMP 3 (Photoshop-style background recovery saves).
#
# - Starts automatically with GIMP (persistent extension, no setup needed).
# - Every few minutes, saves a recovery copy (.xcf) of every open image that
#   has unsaved changes, into  Documents\GIMP Autosave.
# - Never touches the user's own files: it saves a temporary duplicate, so the
#   image's name, Ctrl+S target and "unsaved changes" state stay exactly as they were.
# - Recovery copies are removed once the image is saved or closed.
# - Copies left over from a previous session (crash, power cut, discarded work)
#   are moved to "Documents\GIMP Autosave\Recovered <date>" and the user is told once.
# - Messages and menu labels follow the Windows display language (English/Spanish).

import os
import re
import sys
import shutil
import datetime

import gi
gi.require_version('Gimp', '3.0')
from gi.repository import Gimp, GLib, Gio

INTERVAL_SECONDS = int(os.environ.get('GIMP_AUTOSAVE_SECONDS', '300'))  # 5 minutes
KEEP_RECOVERED_DAYS = 30

EXT_PROC = 'extension-autosave'
OPEN_PROC = 'plug-in-autosave-open-folder'


def _ui_language():
    try:
        import ctypes
        langid = ctypes.windll.kernel32.GetUserDefaultUILanguage()
        return 'es' if (langid & 0x3FF) == 0x0A else 'en'
    except Exception:
        return 'es' if os.environ.get('LANG', '').lower().startswith('es') else 'en'


LANG = _ui_language()
TEXT = {
    'en': {
        'folder': 'GIMP Autosave',
        'recovered': 'Recovered',
        'menu': 'Open Autosave Folder',
        'blurb': 'Open the folder where GIMP keeps automatic recovery copies',
        'found': ('GIMP found work that was not saved last time.\n'
                  'Recovery copies were kept here:\n{0}\n\n'
                  'Open them with File > Open, or File > Open Autosave Folder.'),
        'untitled': 'Untitled',
    },
    'es': {
        'folder': 'GIMP Autoguardado',
        'recovered': 'Recuperado',
        'menu': 'Abrir carpeta de autoguardado',
        'blurb': 'Abre la carpeta donde GIMP guarda copias de recuperación automáticas',
        'found': ('GIMP encontró trabajo que no se guardó la última vez.\n'
                  'Las copias de recuperación están aquí:\n{0}\n\n'
                  'Ábrelas con Archivo > Abrir, o Archivo > Abrir carpeta de autoguardado.'),
        'untitled': 'Sin título',
    },
}[LANG]


def _documents_dir():
    d = GLib.get_user_special_dir(GLib.UserDirectory.DIRECTORY_DOCUMENTS)
    return d or os.path.join(os.path.expanduser('~'), 'Documents')


ROOT = os.path.join(_documents_dir(), TEXT['folder'])
SESSION = os.path.join(ROOT, '.current')


def _safe(name):
    return re.sub(r'[<>:"/\\|?*\x00-\x1f]', '_', name).strip() or TEXT['untitled']


class Autosave(Gimp.PlugIn):

    def do_set_i18n(self, name):
        return False   # labels are chosen from the Windows display language above

    def do_query_procedures(self):
        return [EXT_PROC, OPEN_PROC]

    def do_create_procedure(self, name):
        if name == EXT_PROC:
            proc = Gimp.Procedure.new(self, name, Gimp.PDBProcType.PERSISTENT,
                                      self.run_extension, None)
            proc.set_documentation('Automatic background recovery saves',
                                   'Saves recovery copies of unsaved images every few minutes.',
                                   name)
        else:
            proc = Gimp.Procedure.new(self, name, Gimp.PDBProcType.PLUGIN,
                                      self.run_open_folder, None)
            proc.add_enum_argument('run-mode', 'Run mode', 'The run mode',
                                   Gimp.RunMode, Gimp.RunMode.INTERACTIVE,
                                   GObject_param_readwrite())
            proc.set_menu_label(TEXT['menu'])
            proc.add_menu_path('<Image>/File/[Open]')
            proc.set_documentation(TEXT['blurb'], TEXT['blurb'], name)
        proc.set_attribution('FamiliarGIMP', 'FamiliarGIMP', '2026')
        return proc

    # ---------------- menu item ----------------
    def run_open_folder(self, procedure, config, data):
        os.makedirs(ROOT, exist_ok=True)
        try:
            os.startfile(ROOT)
        except Exception:
            pass
        return procedure.new_return_values(Gimp.PDBStatusType.SUCCESS, GLib.Error())

    # ---------------- background extension ----------------
    def run_extension(self, procedure, config, data):
        procedure.persistent_ready()
        self.persistent_enable()
        self.saved = {}   # image id -> recovery path
        try:
            self._startup()
        except Exception as e:
            self._log('startup error: %r' % (e,))
        GLib.timeout_add_seconds(INTERVAL_SECONDS, self._tick)
        GLib.MainLoop().run()
        return procedure.new_return_values(Gimp.PDBStatusType.SUCCESS, GLib.Error())

    def _log(self, msg):
        try:
            os.makedirs(ROOT, exist_ok=True)
            with open(os.path.join(ROOT, '.autosave-log.txt'), 'a', encoding='utf-8') as f:
                f.write('%s  %s\n' % (datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S'), msg))
        except Exception:
            pass

    def _startup(self):
        os.makedirs(SESSION, exist_ok=True)
        # Hide the working folder from casual browsing.
        try:
            import ctypes
            ctypes.windll.kernel32.SetFileAttributesW(SESSION, 0x2)
        except Exception:
            pass
        leftovers = [f for f in os.listdir(SESSION) if f.lower().endswith('.xcf')]
        if leftovers:
            stamp = datetime.datetime.now().strftime('%Y-%m-%d %H-%M')
            dest = os.path.join(ROOT, '%s %s' % (TEXT['recovered'], stamp))
            os.makedirs(dest, exist_ok=True)
            for f in leftovers:
                shutil.move(os.path.join(SESSION, f), os.path.join(dest, f))
            self._log('moved %d leftover file(s) to %s' % (len(leftovers), dest))
            # GIMP's window isn't up yet while extensions start, so a message sent
            # now would be lost. Show it once the interface is ready.
            msg = TEXT['found'].format(dest)
            GLib.timeout_add_seconds(20, self._show_message, msg)
        # Clean up old recovered folders.
        cutoff = datetime.datetime.now() - datetime.timedelta(days=KEEP_RECOVERED_DAYS)
        for d in os.listdir(ROOT):
            p = os.path.join(ROOT, d)
            if os.path.isdir(p) and d.startswith(TEXT['recovered'] + ' '):
                if datetime.datetime.fromtimestamp(os.path.getmtime(p)) < cutoff:
                    shutil.rmtree(p, ignore_errors=True)

    def _show_message(self, msg):
        Gimp.message(msg)
        return False  # show once

    def _target(self, image):
        f = image.get_file() or image.get_xcf_file()
        base = os.path.splitext(f.get_basename())[0] if f else TEXT['untitled']
        return os.path.join(SESSION, '%s (%d).xcf' % (_safe(base), image.get_id()))

    def _tick(self):
        try:
            os.makedirs(SESSION, exist_ok=True)
            open_ids = set()
            for image in Gimp.get_images():
                iid = image.get_id()
                open_ids.add(iid)
                if image.is_dirty():
                    self._save_copy(image)
                elif iid in self.saved:
                    self._remove(iid)          # user saved it: no recovery copy needed
            for iid in list(self.saved):
                if iid not in open_ids:
                    self._remove(iid)          # image was closed
        except Exception as e:
            self._log('tick error: %r' % (e,))
        return True  # keep the timer running

    def _save_copy(self, image):
        iid = image.get_id()
        path = self._target(image)
        if self.saved.get(iid) and self.saved[iid] != path:
            self._remove(iid)                  # image was renamed
        tmp = path + '.tmp.xcf'
        dup = image.duplicate()
        try:
            ok = Gimp.file_save(Gimp.RunMode.NONINTERACTIVE, dup,
                                Gio.File.new_for_path(tmp), None)
        finally:
            dup.delete()
        if ok and os.path.exists(tmp):
            os.replace(tmp, path)              # never leave a half-written copy
            self.saved[iid] = path
        else:
            self._log('save failed for image %d' % iid)

    def _remove(self, iid):
        path = self.saved.pop(iid, None)
        if path and os.path.exists(path):
            try:
                os.remove(path)
            except OSError:
                pass


def GObject_param_readwrite():
    from gi.repository import GObject
    return GObject.ParamFlags.READWRITE


Gimp.main(Autosave.__gtype__, sys.argv)
