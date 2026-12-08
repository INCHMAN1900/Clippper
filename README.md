# Clippper

**Manage window layouts with less effort and more efficiency.**

Clippper is a lightweight, native macOS window manager that lets you organize windows without memorizing dozens of shortcuts or creating complex configurations.

![Clippper](assets/cover.png)

---

## How Clippper Works: Clips

Instead of separate shortcuts for halves, thirds, quarters, and corners, Clippper centers around **Clips** — a customizable list of screen fractions you cycle through with just four directional shortcuts: **Control + Option + ⬆️ ⬇️ ⬅️ ➡️** *(all shortcuts are configurable)*.

By default, Clips are set to `[1/2, 1/3, 1/4]` horizontally and `[1/1, 1/2, 1/3, 1/4]` vertically. Pressing a directional shortcut repeatedly cycles the window width or height through those sizes, and combining directions places the window into any edge or corner effortlessly.

![Clips Demo](assets/clips.gif)

You can customize the fractions in **Settings → Clips**, and create separate Clip sets for individual displays (for example, swapping directions on a vertical monitor or adding extra fractions for an ultrawide screen).

---

## Other Features

### Movement

Move windows smoothly with **Control + Option + Command + ⬆️ ⬇️ ⬅️ ➡️**. Windows step by their own size and automatically snap to screen edges and corners.

![Movement Demo](assets/movement.gif)

### Pair Mode

Resize any window to the size you want, switch to another resizable window, and press **Control + Option + P** — Clippper automatically moves and resizes it to fill the remaining space.

![Pair Mode Demo](assets/pair-mode.gif)

- **Smart Pair Mode & Three-way Pair**: Flexible edge matching and three-window pairing under **Settings → Advanced**.
- **Pair Window Lock**: Automatically resizes paired windows together when you adjust one of them.

### Actions

Build custom single- or multi-step window workflows (move, resize, switch display, pair, and more) that run sequentially via global shortcuts or the searchable floating Actions menu.

![Actions Editor](assets/actions-editor.png)

![Actions Menu](assets/actions-menu.gif)

### More

- **Automation (Launch with Layout)**: Automatically apply a layout when selected apps launch.
- **Multi-Display & Spaces**: Move windows across displays or to the previous/next Space via shortcuts, or trigger layouts directly from the menu bar.
- **Quick Maximize & Exact Center**: Double-tap `Fn` to maximize, or center windows at the exact screen center.
- **Exclude Apps**: Ignore specific applications from window management.
- **Multi-Language Support**: Instant in-app language switching across 10 languages (English, 简体中文, Français, Deutsch, Русский, 日本語, 한국어, Español, Português, Italiano).

---

## Requirements

- macOS 13.0 or later
- Accessibility permission (**System Settings → Privacy & Security → Accessibility**)

## Build from Source

```bash
git clone https://github.com/INCHMAN1900/Clippper.git
cd Clippper
open Clippper.xcodeproj
```

Select the `Clippper` scheme in Xcode and build/run (`⌘R`).

## License

Clippper is released under the [MIT License](LICENSE).
