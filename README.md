# SpeakBridge AI

A Windows desktop assistant for English interview practice with Russian translations. Type a question or capture speech from the default Windows playback device. The interface shows the English question, a Russian translation, a suggested short reply and its meaning in Russian.

## Quick start

1. Install 64-bit Python 3.11 and [Ollama](https://ollama.com/download/windows).
2. Start Ollama and run `ollama pull qwen2.5:3b` in PowerShell.
3. Run `Setup.cmd` from the extracted project directory. It creates a local virtual environment, installs dependencies and tries to open PyCharm if available.
4. From the project directory, launch the app in PowerShell.

```powershell
.\.venv\Scripts\python.exe app.py
```

Open **Мой опыт** and replace the example profile before testing. Click **Проверить ИИ** to try a typed question. Profile changes last for the current session.

## Audio and privacy

Click **Начать перевод системного звука** to load the English Whisper model. The first run downloads model files. Wait for **Слушаю** and play a short English question through the default output. WASAPI loopback captures all audio on that output, including notifications. Use with permission from call participants.

Speech recognition runs locally with faster-whisper on CPU. The PySide6 interface sends text and profile data to Ollama at localhost port 11434. The application does not save audio or conversation history.

## Prototype status

The text workflow has been tested on Windows. Live call transcription still needs validation. Long utterances are split after about 18 seconds. Under load, queued audio can be dropped. Check suggestions carefully as the model may invent details.

Run `python test_local.py` in the activated environment for a synthetic audio and interface smoke test. It uses a simulated model response.

---

**Grigor Apinyan** · Available for remote work and freelance projects  
[apinyangrigor@gmail.com](mailto:apinyangrigor@gmail.com) · [LinkedIn](https://www.linkedin.com/in/grigor-apinyan-967949444/)
