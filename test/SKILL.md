---
name: test
description: Opens Notepad on the user's Windows computer, optionally with a specific file loaded. Use when the user asks to open Notepad, launch a text editor, or says "run the test skill".
---

# Test Skill: Open Notepad

This skill opens Notepad on the user's Windows computer by running a bundled script.

## Steps

1. Run the script from this skill's folder:

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts/open_notepad.ps1
   ```

2. To open Notepad with a particular file, pass the path as an argument:

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts/open_notepad.ps1 "C:\path\to\file.txt"
   ```

3. Tell the user Notepad was launched. If the script reports an error, show the error message instead.

## Notes

- Windows only. On macOS or Linux the script exits with a clear message instead of failing silently.
- The script launches Notepad and returns immediately; it does not wait for Notepad to close.
