# CtrlAsCmd.spoon

A [Hammerspoon](https://www.hammerspoon.org) Spoon that makes Ctrl act as Cmd, so Ctrl+C, Ctrl+V and so on work as they do on Windows and Linux. The Cmd key still works as usual.

## Install

1. Install [Hammerspoon](https://www.hammerspoon.org) (`brew install --cask hammerspoon`), open it, and allow it under **System Settings > Privacy & Security > Accessibility**.
2. Clone this repo into your Spoons folder:
   ```sh
   git clone https://github.com/EricNelson12/CtrlAsCmd.spoon.git ~/.hammerspoon/Spoons/CtrlAsCmd.spoon
   ```
3. Add this to `~/.hammerspoon/init.lua`:
   ```lua
   hs.loadSpoon("CtrlAsCmd"):start()
   ```
4. Choose **Reload Config** from the Hammerspoon menu bar icon.

## Settings

Ctrl stays Ctrl in Terminal, where Ctrl+C and similar have their own meaning. To change which apps are left alone, set `excludeApps` before `start()`:

```lua
hs.loadSpoon("CtrlAsCmd")
spoon.CtrlAsCmd.excludeApps = {"Terminal", "iTerm2"}
spoon.CtrlAsCmd:start()
```

## License

[MIT](LICENSE)
