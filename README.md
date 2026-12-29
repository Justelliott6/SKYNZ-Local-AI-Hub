# SKYNZ Local AI Hub

**Windows preview 0.1 · Elliott Palmer · Palmer Holdings**

Connect to Ollama, choose a model that fits your computer, and try a prompt. The Hub shows your installed models, offers six starting choices and accepts custom library tags. You can unload a model from memory while keeping its files.

[Download the Windows ZIP](releases/SKYNZ-Local-AI-Hub-0.1-Windows.zip?raw=true) · [Architecture](ARCHITECTURE.md) · [Checksums](releases/SHA256SUMS)

## First launch

1. On Windows 10 or 11, extract the ZIP. Use Windows PowerShell 5.1 and a current Edge or Chrome browser.
2. Double-click **INSTALL AND OPEN.cmd**. The installer creates the **SKYNZ Local AI Hub** desktop shortcut with the SKYNZ rabbit icon and opens it. Keep the console window open.
3. If the Hub shows **Offline**, open Ollama or [install Ollama for Windows](https://ollama.com/download/windows). Select **Reconnect**.
4. Choose an installed text model or confirm a download. Try Qwen 2.5 0.5B first on a machine with limited memory.
5. Enter a short prompt and select **Run test**. The Hub shows the response, elapsed time and generation speed when available.

To run from the extracted folder without creating a shortcut, use **START SKYNZ.cmd**. Close the console to stop the Hub. Ollama may keep running.

## Preview limits

The installer is unsigned. Keep Windows protections enabled. The interface logic has been checked with simulated Ollama responses. Windows installation, desktop launch, downloads and hardware performance still need live testing. See the [Windows checklist](tests/WINDOWS.md).

Model downloads use internet data and disk space. Model weights are separate and each model has its own license. The RAM suggestion is a starting point. Windows can misreport graphics memory. Use trusted local models and non-sensitive test prompts. Filtering names containing “cloud” cannot detect every alias or control Ollama network access.

## Remove the Hub

Close the Hub console, delete its desktop shortcut and remove `%LOCALAPPDATA%\SKYNZ\LocalAIHub\0.1`. Ollama and its models stay installed.

## Development

Run `node tests/smoke.cjs` with Node 22 or newer from the repository root. Node is only needed for this test. The Windows ZIP contains the files in Hub at the archive root. Tag v0.1.0-preview.1 identifies this snapshot. See [release notes](CHANGELOG.md).
