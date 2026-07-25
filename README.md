# screenshot-loop

A tiny macOS script that screenshots the screen, presses the Right Arrow key, and repeats — until you stop it with Ctrl+C.

Useful for capturing every slide of a deck, every page of a document viewer, or any app that advances with the arrow key.

## Usage

```bash
./screenshot-loop.sh                      # 1.5s delay, saves to ./screenshots-<timestamp>
./screenshot-loop.sh 3                    # 3s between steps
./screenshot-loop.sh 2 ~/Desktop/deck     # custom delay and output folder
```

You get a 5-second countdown to click the window you want to capture. Screenshots are saved as numbered PNGs (`0001.png`, `0002.png`, …).

Stop with **Ctrl+C** — not Cmd+C, which just copies text in the terminal. The script traps the interrupt and prints how many screenshots it captured and where they went.

## How it works

Each iteration:

1. `screencapture -x` writes a numbered PNG (`-x` suppresses the shutter sound)
2. Wait `delay` seconds
3. `osascript` sends key code 124 (Right Arrow) to the frontmost application
4. Wait `delay` seconds

The arrow key goes to whatever app is frontmost, so don't click away mid-run.

## Permissions

The first run will prompt for two macOS permissions for your terminal app, both under **System Settings → Privacy & Security**:

- **Screen Recording** — for `screencapture`
- **Accessibility** — for sending the arrow keypress

If screenshots are saving but the pages never advance, Accessibility is the one that's missing.

## Capturing a region instead of the full screen

Add `-R x,y,w,h` to the `screencapture` line:

```bash
screencapture -x -R 0,0,1440,900 "$file"
```

## Requirements

macOS. Uses only built-in tools — `screencapture` and `osascript`, no dependencies.

## License

MIT
