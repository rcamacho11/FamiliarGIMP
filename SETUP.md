# Setting up FamiliarGIMP on another computer

This guide is for anyone setting up FamiliarGIMP on a Windows PC, including for someone who isn't technical. It takes about 5 minutes, plus a few more if GIMP still needs downloading.

**Contents:** [Before you start](#before-you-start) · [Install](#install-the-easy-way) · [Check it worked](#check-that-it-worked) · [Change the language](#change-the-language) · [Day-to-day use](#day-to-day-use) · [Undo](#undo-everything) · [Install by hand](#install-by-hand-advanced) · [Troubleshooting](#troubleshooting)

---

## Before you start

| You need | Notes |
|---|---|
| Windows 10 (version 1903 or newer) or Windows 11 | |
| An internet connection | Only to download GIMP and for automatic updates |
| An administrator account, or someone who knows its password | Needed once, to turn on automatic updates |
| GIMP 3 | **Optional.** If GIMP 3 isn't installed, the installer installs it for you. |

If GIMP is open, save any work and close it first.

## Install (the easy way)

1. **Get the files.** Download the FamiliarGIMP zip, then right-click it and choose **Extract All…** › **Extract**. Don't run it from inside the zip.
2. **Start the installer.** Open the extracted folder and double-click **`Install.bat`**.
   - If a blue **"Windows protected your PC"** box appears, click **More info**, then **Run anyway**. Windows shows this for any file downloaded from the internet that isn't from a big publisher.
3. **Wait.** A black window shows each step. If GIMP isn't installed yet, this is when it downloads.
4. **Click Yes.** Windows asks *"Do you want to allow this app to make changes to your device?"* Click **Yes**. That permission is only used to set up automatic updates.
5. **Done.** When it says **All done**, press any key to close the window.

> **Setting it up for someone else?** Do all of the steps above while signed in to **their** Windows account. Settings are per account, so installing from your own account won't change theirs.

## Check that it worked

Open GIMP from the Start menu, then check these:

- [ ] The window is **dark gray**, with the toolbar on the left and the panels on the right: **Color** at the top, tool options in the middle and **Layers** at the bottom.
- [ ] Press <kbd>B</kbd>: the **brush** is selected. Press <kbd>V</kbd>: the **Move** tool is selected.
- [ ] Open a photo and press <kbd>Ctrl</kbd>+<kbd>L</kbd>: the **Levels** window opens.
- [ ] The **File** menu has **Open Autosave Folder**.

If any of these are wrong, see [Troubleshooting](#troubleshooting).

## Change the language

GIMP uses the same language as Windows, so there's nothing to set in GIMP. To switch it, for example to **Spanish (Mexico)**:

1. Open **Settings** › **Time & language** › **Language & region**.
2. Next to **Preferred languages**, click **Add a language**, search for **Español (México)**, click **Next**, tick **Set as my Windows display language**, then click **Install**.
3. Sign out and back in when Windows asks.

GIMP opens in Spanish the next time it starts, and so do the autosave messages and menu item. The shortcuts don't change. Switch back the same way.

## Day-to-day use

| What | What happens |
|---|---|
| **Autosave** | Every 5 minutes, a copy of any image with unsaved changes is saved to **Documents › GIMP Autosave**. Your own files are never touched, and you still save normally with <kbd>Ctrl</kbd>+<kbd>S</kbd>. |
| **After a crash or power cut** | When GIMP opens next, it shows a message saying where the unsaved work is. Open it with **File › Open Autosave Folder**. |
| **Updates** | GIMP updates itself in the background around noon, but never while it's open. Nothing to click. |
| **Saving as JPG or PNG** | **File › Export As** (<kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>W</kbd>). <kbd>Ctrl</kbd>+<kbd>S</kbd> saves GIMP's own `.xcf` format, which keeps layers, like a `.psd`. |
| **Changing a shortcut** | **Edit › Keyboard Shortcuts**, search for the action, then press the new keys. |

## Undo everything

Double-click **`Uninstall.bat`** in the same folder, and click **Yes** when Windows asks. It does this:

- Puts back the GIMP settings from before FamiliarGIMP was installed. The installer saved them to `%APPDATA%\GIMP\3.x-backup-<date>`.
- Turns off automatic updates.
- Keeps GIMP installed, and keeps your autosave copies in **Documents › GIMP Autosave**.

## Install by hand (advanced)

For anyone who wants to see each step, or to install without the batch file.

1. Install GIMP 3 from [gimp.org](https://www.gimp.org/downloads/) or with `winget install --id GIMP.GIMP --exact`. Open it once and close it, so it makes its settings folder.
2. Close GIMP, then back up `%APPDATA%\GIMP\3.2` (use your GIMP version number).
3. Copy everything inside `gimp-config\` into `%APPDATA%\GIMP\3.2`, replacing existing files.
4. In `%APPDATA%\GIMP\3.2\themes\PhotoshopLike\`, open each `.css` file and replace `{{GIMP_DATA_URL}}` with the file URL of GIMP's data folder, for example:
   ```text
   file:///C:/Program%20Files/GIMP%203/share/gimp/3.0
   ```
5. Optional, automatic updates: copy `scripts\update-gimp.ps1` to `%LOCALAPPDATA%\GIMP-AutoUpdate\`, then in an **administrator** PowerShell window run:
   ```powershell
   .\scripts\register-update-task.ps1 -UserId "$env:USERDOMAIN\$env:USERNAME" `
       -ScriptPath "$env:LOCALAPPDATA\GIMP-AutoUpdate\update-gimp.ps1"
   ```
   Run this from the account that will use GIMP.

To install without automatic updates, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -NoAutoUpdate
```

### Where everything goes

| Path | What |
|---|---|
| `%APPDATA%\GIMP\3.x\` | GIMP settings: shortcuts, theme, layout, autosave plug-in |
| `%APPDATA%\GIMP\3.x-backup-<date>\` | Backup made by the installer |
| `%LOCALAPPDATA%\GIMP-AutoUpdate\` | Update script and `update-log.txt` |
| Task Scheduler › **GIMP Auto Update** | Daily update check, at noon |
| `Documents\GIMP Autosave\` | Autosave copies, and `Recovered <date>` folders after a crash (`GIMP Autoguardado` when Windows is in Spanish) |

## Troubleshooting

| Problem | Fix |
|---|---|
| **GIMP takes a minute or two to open the first time** | That's normal right after installing. GIMP scans its add-ons once, and later starts are quick. |
| **Nothing happens when I double-click `Install.bat`** | Make sure you extracted the zip first. Right-click `Install.bat` › **Properties**, tick **Unblock** if you see it, click **OK** and try again. |
| **"Setup stopped: winget was not found"** | Install GIMP from [gimp.org/downloads](https://www.gimp.org/downloads/), open it once, close it, and run `Install.bat` again. |
| **GIMP looks unchanged** | GIMP was probably open during setup. Close it fully, run `Install.bat` again, then reopen GIMP. |
| **The theme looks light or plain** | GIMP may be in a different folder than expected. Run `Install.bat` again, which points the theme at the right folder. Or pick **Edit › Preferences › Interface › Theme › PhotoshopLike**. |
| **Panels are in the wrong place** | **Windows › Recently Closed Docks**, or run `Install.bat` again with GIMP closed to reset the layout. |
| **"Automatic updates could not be turned on"** | The permission box was closed or **No** was clicked. Run `Install.bat` again and click **Yes**. Everything else was already set up. |
| **Did updates run?** | Open `%LOCALAPPDATA%\GIMP-AutoUpdate\update-log.txt`. *No available upgrade found* means GIMP is already up to date. |
| **Turn off updates without uninstalling** | Start menu › **Task Scheduler** › **Task Scheduler Library** › right-click **GIMP Auto Update** › **Disable**. |
| **GIMP says it found unsaved work, but I discarded it on purpose** | That's expected. Ignore it, or delete the `Recovered` folder it names. Old ones are deleted after 30 days. |
