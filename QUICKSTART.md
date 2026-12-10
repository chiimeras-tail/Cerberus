## Quick start
1. **Get files for the USB:** download them from the Releases page.
2. **Copy the latest release folder's contents to the drive** (so the drive root holds `bin`, `app`, `engine`, `models`, and the launch scripts).
3. **Add the Ollama engine** for each OS you want, from <https://github.com/ollama/ollama/releases>:
   | OS | Download | Put it in |
   |---|---|---|
   | Windows | `ollama-windows-amd64.zip` | `engine/win/` (so `ollama.exe` is directly inside) |
   | macOS | `ollama-darwin.tgz` | `engine/mac/` |
   | Linux | `ollama-linux-amd64.tar.zst` | `engine/linux/` |
**Note:** extract Ollama engine to the correct OS folder. *ex:* extract `ollama-linux-amd64.tar.zst` to </engine/linux>. do not keep compressed folder in the engine folder.

4.   **Download the models** (internet needed once, about 10-15 GB): run `install-models-windows.bat`
   or `bash install-models-unix.sh`. They download whatever `data/models.json` lists. Models are shared by all operating systems.
5. **Launch:** Double click `launch-windows.bat` file on windows, or `bash launch-unix.sh` on macOS/Linux.
   Add `--web` for the browser GUI or `--full` for the full-screen interface.

**NOTE:** When you first start a chat with cerberus it has to load the model. This may take longer than you expect it to. After the initial loading of the model the responses will be faster. lastly, each time you change the model it has to reload the model again, so this delay will happen on the initial message to a model.

Operating systems block USB autorun, so launching is always one manual step.

## Updating
1. **Download the latest “update” zip:** go to releases and look for the latest update zip
2. **Update your USB files:** copy and paste the files, choose “replace replace files” when prompted.
   
Now you are ready to go!
