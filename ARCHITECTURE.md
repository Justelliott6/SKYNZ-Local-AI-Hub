# How SKYNZ Local AI Hub works

Elliott Palmer’s design principle is to let the system manage the work and call a model only when the task needs inference.

In this preview, checking available memory, listing models, choosing a starting model and tracking downloads all run as ordinary code. Only the prompt test needs text generation.

~~~mermaid
flowchart TD
  A[Desktop shortcut] --> B[PowerShell Hub]
  B --> C[Windows hardware inventory]
  B --> D[Browser interface]
  D -->|User action| B
  B --> E[Local Ollama service]
  E -->|Confirmed download| F[Model registry]
~~~

## What happens during a test

1. The launcher checks Ollama on 127.0.0.1 port 11434. If needed, it tries to launch the executable from the default per-user installation.
2. Hub.ps1 reads Windows hardware information and starts a localhost HTTP listener on a random high port. The page uses a per-launch request token. The listener processes one operation at a time.
3. The interface lists models through /api/tags. Below 7 GB of reported system RAM it suggests Qwen 2.5 0.5B. From 7 GB it suggests Qwen 2.5 3B, and from 15 GB it suggests Qwen 3 4B. The user chooses the model. The Hub does not change GPU settings.
4. A confirmed download streams progress from /api/pull. The percentage applies to the current layer.
5. Run test calls /api/generate with a 2,048-token context and up to 384 generated tokens. Unload uses the same endpoint with keep_alive set to zero.

## Boundaries

The Hub does not store a conversation database. Browser state and Ollama are separate. The localhost token cannot protect against malicious software running on the same PC. Close the console after use.

Automatic task routing, persistent shared memory, agent governance, Floater recovery, voice control and image generation remain future work. This preview does not benchmark CPU versus GPU performance.

Related projects include the [Personal AI Architecture Lab](https://github.com/Justelliott6/Personal-AI-Architecture-Lab) and [SKYNZ Firebase Hybrid AI](https://github.com/Justelliott6/SKYNZ-Firebase-Hybrid-AI).
