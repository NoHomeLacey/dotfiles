# macOS helpers

## tile-windows

Tiles three apps on the current screen, which macOS's built-in tiling can't do
(it only does halves and quarters):

```
+-------------+-------------+
|             |             |
|   Hermes    |             |
|   (2/3)     |   Safari    |
|             |             |
+-------------+             |
|  iTerm2     |             |
|  (1/3)      |             |
+-------------+-------------+
```

Change the apps or the split with the `property` lines at the top of
`tile-windows.applescript`.

### Install

```bash
./macos/install-tile-windows.sh
osascript ~/Scripts/tile-windows.scpt   # test
```

The first run asks for Accessibility access for the app running it (iTerm2 here).
If you get error -1719, grant it in **System Settings > Privacy & Security >
Accessibility**.

### Keyboard shortcut

1. Open **Shortcuts** and click **+** to make a new shortcut. Name it `Tile Windows`.
2. Add a **Run Shell Script** action containing:
   `osascript "$HOME/Scripts/tile-windows.scpt"`
3. Open the shortcut's details pane (the **i** button), click **Add Keyboard
   Shortcut** and press your combo, e.g. `Ctrl+Opt+Cmd+T`.
4. Run it once from Shortcuts. Then add **Shortcuts** (and, if prompted,
   **Shortcuts Events** or **WorkflowKit**) to **Privacy & Security >
   Accessibility**.

If the hotkey does nothing but running the shortcut from the app works, the
combo is probably taken by another app. Pick a different one.
