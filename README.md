<div align="center">

<img src="assets/logo.svg" alt="FamiliarGIMP logo: a paintbrush and a blue paint stroke on a dark gray tile" width="112">

# FamiliarGIMP

**GIMP 3, set up to look and work like Photoshop.**<br>
Photoshop shortcuts, a Photoshop-style dark theme and panel layout, background autosave and automatic updates. One double-click to install.

![GIMP 3.2](https://img.shields.io/badge/GIMP-3.2-5C5543?logo=gimp&logoColor=white)
![Windows 10 | 11](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?logo=windows&logoColor=white)
![PowerShell 5.1](https://img.shields.io/badge/PowerShell-5.1-5391FE?logo=powershell&logoColor=white)
![Python 3](https://img.shields.io/badge/plug--in-Python%203-3776AB?logo=python&logoColor=white)
![Based on PhotoGIMP](https://img.shields.io/badge/based%20on-PhotoGIMP%203.1-2F6FEB)
![No subscription](https://img.shields.io/badge/subscription-none-3A8F36)
![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-5B6270)

**[Download FamiliarGIMP](https://github.com/rcamacho11/FamiliarGIMP/archive/refs/heads/main.zip)** for Windows

[Overview](#overview) · [Features](#features) · [Shortcuts](#shortcuts) · [How it works](#how-it-works) · [Install](#install) · [Project layout](#project-layout) · [Design notes](#design-notes-and-limitations) · [Roadmap](#roadmap)

</div>

<!-- Add a screenshot of GIMP after install here, e.g.:
<p align="center"><img src="assets/screenshot.png" alt="GIMP with the FamiliarGIMP theme, Photoshop-style toolbar on the left and Color, Properties and Layers panels on the right" width="100%"></p>
-->

---

## Overview

Plenty of people learned to edit photos in Photoshop and don't want a monthly subscription, but GIMP's shortcuts, menus and layout feel foreign. FamiliarGIMP closes that gap. It starts from [PhotoGIMP](https://github.com/Diolinux/PhotoGIMP), the best-known Photoshop layout for GIMP, adds the shortcuts and panels it leaves out, and adds the things a non-technical person expects to just work: autosave, updates and their own language.

| | |
|---|---|
| **What it is** | A settings pack and installer for GIMP 3 on Windows |
| **Who it's for** | People used to Photoshop, and anyone setting up GIMP for a family member or a classroom |
| **Install** | Double-click `Install.bat`. It installs GIMP too if it's missing. |
| **Undo** | Double-click `Uninstall.bat`. Your old settings come back from the automatic backup. |
| **Cost** | Free. GIMP is free and open source, and so is this. |
| **Privacy** | Nothing is sent anywhere. The only network use is Windows checking for GIMP updates. |

## Features

| Feature | Status |
|---|---|
| **Photoshop keyboard shortcuts**: tools, layers, adjustments, selections, zoom | Done |
| **Photoshop-style dark theme**: `#323232` panels, darker input fields, blue accent | Done |
| **Essentials panel layout**: Color and Swatches, then tool options and Brushes, then Layers, Channels, Paths and History | Done |
| Starts on the **Move tool**, with a **start screen** of recent files | Done |
| **Autosave**: recovery copies of unsaved work every 5 minutes, never touching your own files | Done |
| **Recovery after a crash or power cut**, with a message saying where the work is | Done |
| **File > Open Autosave Folder** menu item | Done |
| **Automatic GIMP updates**, never while GIMP is open | Done |
| **Follows the Windows display language** (GIMP is translated into 80+ languages) | Done |
| One-click install, automatic backup, one-click uninstall | Done |
| Content-Aware Fill equivalent (Resynthesizer "Heal Selection") | Planned |
| Horizontal tool options bar like Photoshop's | Not possible in GIMP 3 |

## Shortcuts

The common Photoshop shortcuts work as you'd expect. Every key was checked so that no two actions share one.

| Shortcut | Action |
|---|---|
| <kbd>V</kbd> · <kbd>M</kbd> · <kbd>Shift</kbd>+<kbd>M</kbd> · <kbd>L</kbd> · <kbd>W</kbd> · <kbd>C</kbd> | Move · Rectangle select · Ellipse select · Lasso · Magic wand · Crop |
| <kbd>B</kbd> · <kbd>E</kbd> · <kbd>S</kbd> · <kbd>J</kbd> · <kbd>O</kbd> · <kbd>R</kbd> | Brush · Eraser · Clone stamp · Healing · Dodge and burn · Smudge |
| <kbd>I</kbd> · <kbd>P</kbd> · <kbd>T</kbd> · <kbd>G</kbd> · <kbd>Shift</kbd>+<kbd>G</kbd> · <kbd>Z</kbd> | Eyedropper · Pen (paths) · Text · Gradient · Paint bucket · Zoom |
| <kbd>[</kbd> <kbd>]</kbd> · <kbd>Shift</kbd>+<kbd>[</kbd> <kbd>]</kbd> | Brush size · Brush hardness |
| <kbd>D</kbd> · <kbd>X</kbd> · <kbd>F</kbd> | Default colors · Swap colors · Full screen |
| <kbd>Ctrl</kbd>+<kbd>T</kbd> · <kbd>Shift</kbd>+<kbd>T</kbd> | Free transform · Scale |
| <kbd>Ctrl</kbd>+<kbd>J</kbd> · <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>N</kbd> · <kbd>Ctrl</kbd>+<kbd>G</kbd> | Duplicate layer · New layer · New layer group |
| <kbd>Ctrl</kbd>+<kbd>E</kbd> · <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>E</kbd> | Merge down · Merge visible |
| <kbd>Ctrl</kbd>+<kbd>[</kbd> <kbd>]</kbd> · <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>[</kbd> <kbd>]</kbd> | Move layer down or up · to the bottom or top |
| <kbd>Ctrl</kbd>+<kbd>L</kbd> · <kbd>M</kbd> · <kbd>U</kbd> · <kbd>B</kbd> · <kbd>I</kbd> | Levels · Curves · Hue/Saturation · Color balance · Invert |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>U</kbd> | Desaturate |
| <kbd>Ctrl</kbd>+<kbd>D</kbd> · <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>I</kbd> | Deselect · Invert selection |
| <kbd>Ctrl</kbd>+<kbd>Z</kbd> · <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Z</kbd> | Undo · Redo (<kbd>Ctrl</kbd>+<kbd>Y</kbd> still works) |
| <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>I</kbd> · <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>C</kbd> | Image size · Canvas size |
| <kbd>Alt</kbd>+<kbd>Backspace</kbd> · <kbd>Ctrl</kbd>+<kbd>Backspace</kbd> | Fill with foreground · Fill with background |
| <kbd>Ctrl</kbd>+<kbd>0</kbd> · <kbd>Ctrl</kbd>+<kbd>1</kbd> · <kbd>Ctrl</kbd>+<kbd>+</kbd> <kbd>-</kbd> · <kbd>Ctrl</kbd>+<kbd>R</kbd> | Fit on screen · 100% · Zoom in and out · Rulers |
| <kbd>F7</kbd> · <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>W</kbd> | Layers panel · Export As |

<details>
<summary><b>What changed from GIMP's own shortcuts</b></summary>

<br>

To make room for the Photoshop keys, these GIMP defaults moved or were removed:

| GIMP default | Now |
|---|---|
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>E</kbd> Export As | <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>W</kbd>, as in Photoshop |
| <kbd>Ctrl</kbd>+<kbd>L</kbd> Layers panel | <kbd>F7</kbd>, as in Photoshop |
| <kbd>Ctrl</kbd>+<kbd>I</kbd> Invert selection | <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>I</kbd> |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Z</kbd> Strong undo | Removed (now Redo) |
| <kbd>Ctrl</kbd>+<kbd>1</kbd> Open recent file 1 | Removed (now 100% zoom) |
| <kbd>Ctrl</kbd>+<kbd>B</kbd> Toolbox, <kbd>Ctrl</kbd>+<kbd>G</kbd> Gradients panel | Removed (now Color balance, New group) |
| <kbd>B</kbd> Paths, <kbd>P</kbd> Paintbrush | <kbd>P</kbd> Paths, <kbd>B</kbd> Paintbrush |

Everything can still be changed in **Edit > Keyboard Shortcuts**.

</details>

## How it works

FamiliarGIMP doesn't modify GIMP itself. Everything lives in GIMP's own settings folder for your Windows account, plus one scheduled task for updates. That's why updates don't undo it and uninstalling is clean.

```mermaid
flowchart LR
    BAT["Install.bat"] --> PS["install.ps1"]
    PS --> FIND{"GIMP 3<br/>installed?"}
    FIND -- no --> WG["winget install<br/>GIMP.GIMP"] --> FIND
    FIND -- yes --> CLOSE["Wait until<br/>GIMP is closed"]
    CLOSE --> BAK["Back up<br/>%APPDATA%\GIMP\3.x"]
    BAK --> COPY["Copy gimp-config\<br/>shortcuts · theme · layout · autosave"]
    COPY --> THEME["Point the theme at<br/>this PC's GIMP folder"]
    THEME --> TASK["Register 'GIMP Auto Update'<br/>(one Windows permission prompt)"]
```

### Autosave

Photoshop saves recovery information in the background and only shows it after a crash. GIMP 3 has no timed autosave, so FamiliarGIMP adds a small Python plug-in that does the same job. It starts with GIMP as a background extension, and every 5 minutes it does this:

```mermaid
sequenceDiagram
    participant T as Timer (every 5 min)
    participant A as Autosave plug-in
    participant G as GIMP
    participant F as Documents\GIMP Autosave

    T->>A: tick
    A->>G: list open images
    loop each image with unsaved changes
        A->>G: duplicate the image (in memory)
        A->>F: save the duplicate as .xcf (temp file, then rename)
        A->>G: delete the duplicate
    end
    A->>F: delete copies of images that were saved or closed
```

Saving a **duplicate** matters: saving the original from a plug-in would make GIMP think it now lives in the autosave folder, so the next <kbd>Ctrl</kbd>+<kbd>S</kbd> would go to the wrong place. The duplicate leaves the image's name, save location and "unsaved changes" state exactly as they were.

On the next start, any copies left behind (after a crash, a power cut or a frozen PC) move to a dated `Recovered` folder, and GIMP shows a message with the location.

### Updates and language

| | How |
|---|---|
| **Updates** | A Windows scheduled task runs `winget upgrade GIMP.GIMP` daily at noon, or at the next start if the PC was off. It skips the run if GIMP is open. Results go to `%LOCALAPPDATA%\GIMP-AutoUpdate\update-log.txt`. |
| **Settings survive updates** | Minor updates (3.2.8 → 3.2.9) keep the same settings folder. For a new series (3.2 → 3.4), GIMP copies the old folder on first start. |
| **Language** | GIMP's language is set to "system". On Windows that means the **display language** (`GetUserDefaultUILanguage`), so changing Windows to Spanish (Mexico) makes GIMP Spanish the next time it opens. The autosave messages and menu item follow it too. |

## Install

1. [Download the zip](https://github.com/rcamacho11/FamiliarGIMP/archive/refs/heads/main.zip) and extract it.
2. Double-click **`Install.bat`**.
3. Click **Yes** when Windows asks for permission (for automatic updates).

Step-by-step instructions with what to click, plus how to install by hand and fix common problems, are in **[SETUP.md](SETUP.md)**.

## Project layout

```text
FamiliarGIMP/
├── Install.bat                     # double-click to install
├── Uninstall.bat                   # double-click to restore the old settings
├── SETUP.md                        # step-by-step setup guide
├── scripts/
│   ├── install.ps1                 #   finds or installs GIMP, backs up, copies settings
│   ├── uninstall.ps1               #   restores the backup, removes the update task
│   ├── register-update-task.ps1    #   creates the "GIMP Auto Update" task (runs elevated)
│   └── update-gimp.ps1             #   what the task runs: winget upgrade, skipped if GIMP is open
├── gimp-config/                    # copied into %APPDATA%\GIMP\3.x
│   ├── shortcutsrc                 #   Photoshop shortcuts
│   ├── gimprc                      #   preferences: theme, 50 undo steps, canvas color, start screen
│   ├── sessionrc                   #   panel layout
│   ├── contextrc · toolrc          #   Move tool first, Photoshop-like toolbox order
│   ├── themes/PhotoshopLike/       #   dark gray theme with a blue accent
│   ├── plug-ins/autosave/          #   the autosave plug-in (Python 3)
│   └── filters/ · plug-in-settings/ · splashes/ · tool-options/   # from PhotoGIMP
└── assets/logo.svg
```

## Design notes and limitations

What I chose on purpose, and what can't be done:

- **Settings, not a fork.** Everything is plain GIMP configuration and a plug-in. GIMP updates keep working, and nothing has to be rebuilt.
- **No Adobe icons or artwork.** Adobe's icons and interface art are copyrighted, so the theme only borrows the idea: the gray tones, layout and blue accent. Icons are GIMP's own symbolic set.
- **Tool options live in a panel, not a bar.** Photoshop shows them in a strip under the menu. GIMP 3 can't dock anything horizontally there, so they sit at the top of the right-hand panel instead.
- **No Contextual Task Bar or generative AI tools.** Those are Photoshop-only features with no GIMP equivalent. GIMP 3's non-destructive filters (the **fx** icon on layers) cover adjustment layers.
- **Autosave keeps copies after a discard.** A plug-in can't see GIMP quitting, so if you close GIMP and choose *Discard Changes*, the next start still reports "unsaved work found". Recovered folders are deleted after 30 days.
- **Overwrites earlier GIMP preferences.** Install replaces the settings files it ships, after backing up the whole folder. `Uninstall.bat` puts the backup back.
- **Windows only, for now.** The settings work on any OS, but the installer, update task and autosave folder paths are Windows-specific.

## Roadmap

| Done | Next | Later |
|---|---|---|
| Photoshop shortcuts with conflict check, theme, panel layout, autosave and recovery, auto update, language follows Windows, installer and uninstaller | Screenshots in this README, Content-Aware Fill through Resynthesizer once a trusted GIMP 3 Windows build exists | macOS and Linux installers, an autosave interval setting in Preferences |

## Acknowledgements

Built on **[PhotoGIMP](https://github.com/Diolinux/PhotoGIMP)** by Diolinux (GPL-3.0), which provides the base shortcut map, toolbox order, tool presets and splash screen. Thanks to the **[GIMP](https://www.gimp.org)** team for GIMP 3.

Photoshop is a trademark of Adobe. FamiliarGIMP isn't affiliated with or endorsed by Adobe or the GIMP project.

## License

FamiliarGIMP is free software under the [GNU General Public License v3.0](LICENSE), the same license as PhotoGIMP. You can use, change and share it, and if you share a changed version, you share its source too.
