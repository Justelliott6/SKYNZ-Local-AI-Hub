SKYNZ LOCAL AI HUB 0.1 | Windows preview
Windows 10/11, Windows PowerShell 5.1 and a current Edge or Chrome browser.

1. Extract All. Open the extracted folder.
2. Double-click INSTALL AND OPEN.cmd. It installs only the Hub under
   %LOCALAPPDATA%\SKYNZ\LocalAIHub\0.1 and creates or updates the
   SKYNZ Local AI Hub desktop shortcut. It opens the shortcut immediately.
3. Keep the console open while using the Hub. If the browser does not
   open, use the localhost address printed there. START SKYNZ.cmd also
   runs the Hub directly from the extracted folder without installing.
4. If offline, use Get Ollama to install it from its official site,
   open Ollama, then click Reconnect. The Hub tries to start Ollama
   from its default user install if the local service is offline.
5. Choose an installed text model or download one. Start small.
   Run test sends the prompt to the selected model via local Ollama.
   Use only trusted local models. Cloud-named tags are filtered, but
   the Hub cannot detect all aliases or control Ollama's network settings.
   Use only non-sensitive prompts while testing.
6. Close the console to stop the Hub. Ollama may remain running.
   Delete the desktop shortcut and the 0.1 folder to remove the Hub.
   Your Ollama installation and model files remain.

This unsigned preview does not require changes to Beta 9. Do not disable
Windows protections. If blocked, record the error for troubleshooting.
The Hub handles one operation at a time. For a stuck transfer close the
console, reopen the desktop shortcut and retry. Downloads require internet.
The Hub does not bundle model weights. Each model has its own license.
Hardware estimates do not guarantee fit. VRAM reporting may be inaccurate.
