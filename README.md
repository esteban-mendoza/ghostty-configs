# ghostty-configs

A compact Ghostty configuration for macOS with a transparent native title bar,
a translucent background, inactive-pane dimming, and split shortcuts. It also
includes macOS-style text editing shortcuts.

Tested with Ghostty 1.4.0 and Zsh 5.9 on macOS.

## Contents

| Path | Purpose |
| --- | --- |
| `config.ghostty` | Ghostty appearance, splits, shell integration, and keyboard shortcuts |
| `shaders/dim-inactive.glsl` | Custom shader that dims and desaturates unfocused panes |

## Requirements

- Ghostty 1.4.0 or newer. The shader uses the `iFocus` value, which is not
  available in older releases.
- macOS for the title-bar and Option key settings.

## Installation

### Before you start

1. Install Ghostty, for example with `brew install --cask ghostty`.
2. If Ghostty is open, quit it with `Command+Q`.
3. Open the macOS Terminal app (`/Applications/Utilities/Terminal.app`).
   Run all commands in steps 1 to 3 in Terminal, in the same window.

### 1. Clone the repository

In Terminal:

```sh
git clone https://github.com/esteban-mendoza/ghostty-configs.git "$HOME/ghostty-configs"
```

The commands below use the path `$HOME/ghostty-configs`. If you clone the
repository to a different location, change the paths.

The installation copies all files into `~/.config/ghostty`. Nothing loads files
from the repository, so you can delete the repository after you install.

### 2. Back up your current Ghostty configuration

In Terminal:

```sh
GHOSTTY_DIR="$HOME/.config/ghostty"
APP_SUPPORT="$HOME/Library/Application Support/com.mitchellh.ghostty"
mkdir -p "$GHOSTTY_DIR/backup"
mv "$GHOSTTY_DIR/config" "$GHOSTTY_DIR/backup/" 2>/dev/null || true
cp -p "$GHOSTTY_DIR/config.ghostty" "$GHOSTTY_DIR/backup/" 2>/dev/null || true
cp -p "$GHOSTTY_DIR/shaders/dim-inactive.glsl" "$GHOSTTY_DIR/backup/" 2>/dev/null || true
mv "$APP_SUPPORT/config.ghostty" "$GHOSTTY_DIR/backup/config.app-support.ghostty" 2>/dev/null || true
```

On macOS, Ghostty can also read a configuration file in
`~/Library/Application Support/com.mitchellh.ghostty`. On the first start,
Ghostty puts a template with only comments there. The commands move this file
to the backup, so that only one configuration file is active. If you added
settings to it, copy them into `~/.config/ghostty/config.ghostty` after step 3.

The commands also move `config` (the file name before Ghostty 1.4) to the
backup.

### 3. Install the configuration

In Terminal:

```sh
mkdir -p "$HOME/.config/ghostty/shaders"
cp "$HOME/ghostty-configs/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
cp "$HOME/ghostty-configs/shaders/dim-inactive.glsl" "$HOME/.config/ghostty/shaders/"
/Applications/Ghostty.app/Contents/MacOS/ghostty +validate-config
```

Do step 2 first, because these commands replace your current files. The last
command reads the configuration and shows errors. If it shows no output, the
configuration is correct.

### 4. Open Ghostty and check the installation

1. Quit Terminal.
2. Open Ghostty.
3. Push `Command+D`. A new pane opens on the right. The left pane becomes
   darker and less saturated.
4. Push `Control+Shift+Left`. The focus moves to the left pane.
5. Type `Option+2` and `Option+3`. On Latin American and Spanish layouts,
   Ghostty types `@` and `#`.

### Delete the repository (optional)

After the installation works, you can delete `$HOME/ghostty-configs`. Your
configuration uses only the copies in `~/.config/ghostty`.

### Apply later changes

Edit the files in `~/.config/ghostty`. To get updates from this repository,
clone or pull it again and do step 3 again. Step 3 replaces your local copies,
so back up your changes first.

After you edit `config.ghostty`, reload the configuration with
`Command+Shift+,`. If you change `macos-option-as-alt` or `macos-titlebar-style`,
quit Ghostty with `Command+Q` and open it again.

## Pane shortcuts

| Shortcut | Action |
| --- | --- |
| `Command+D` | Create a pane to the right |
| `Command+Shift+D` | Create a pane below |
| `Command+Option+D` | Create a pane to the left |
| `Control+Shift+Arrow` | Move focus to the pane in that direction |
| `Command+Control+Arrow` | Resize the current pane |
| `Command+Control+=` | Make all panes equal in size |
| `Command+Shift+Enter` | Zoom the current pane, or show all panes again |

Each new pane starts in the working directory of the current pane. Only
`Command+Option+D` comes from this configuration. The other pane shortcuts
are Ghostty defaults.

## Keyboard shortcuts

| Shortcut | Action |
| --- | --- |
| `Option+Left` / `Option+Right` | Move backward or forward by one word |
| `Command+Left` / `Command+Right` | Move to the beginning or end of the line |
| `Option+Backspace` | Delete the previous word |
| `Option+Delete` | Delete the next word |
| `Command+Backspace` | Delete from the cursor to the beginning of the line |
| `Command+Z` / `Command+Shift+Z` | Undo / redo |
| `Command++` / `Command+-` | Increase / decrease font size |
| `Command+0` | Reset font size |
| `Command+Option+Left` / `Command+Option+Right` | Previous / next tab |
| `Command+Shift+Left` / `Command+Shift+Right` | Move the current tab left / right |

The text-editing shortcuts send readline and Emacs control sequences, so they
work in Zsh and in applications that use readline-style key bindings.

`Command+Z` sends undo to the shell. This replaces the Ghostty undo function,
which opens a closed tab or pane again. `Command+Option+Left` and
`Command+Option+Right` change tabs. This replaces the Ghostty default, which
moves the focus between panes.

## Customization

The most useful settings in `config.ghostty` are:

```conf
font-size = 13
background-opacity = 0.75
window-width = 120
window-height = 30
```

`window-width` and `window-height` are in cells, not pixels.

To change the inactive-pane appearance, edit these values in
`shaders/dim-inactive.glsl`:

```glsl
const float INACTIVE_DIM = 0.55;
const float INACTIVE_SATURATION = 0.75;
```

`INACTIVE_DIM` is the fraction of the original brightness that stays.
`INACTIVE_SATURATION` is the fraction of the original saturation that stays.

To dim only unfocused splits, and not all panes when Ghostty is not the active
app, remove the `custom-shader` and `custom-shader-animation` lines. Then set
`unfocused-split-opacity = 0.55`. This method does not change the saturation.

## Notes

- `macos-option-as-alt = false` keeps the native macOS behavior of Option, so
  characters that your keyboard layout types with Option still work. For
  example, Option+2 types `@` and Option+3 types `#` on Latin American and
  Spanish layouts.

  Trade-off: programs that run in Ghostty do not get Alt+key from Option. For
  example, Zsh `Alt+.` (insert last argument), Emacs `Meta` keys, and Alt keys
  in tmux or Vim do not work from Option. Pick the value that matches how you
  use the keyboard:

  | Value | Option types layout characters | Option sends Alt to programs |
  | --- | --- | --- |
  | `false` (default here) | Both Option keys | Neither |
  | `left` | Right Option only | Left Option only |
  | `right` | Left Option only | Right Option only |
  | `true` | Neither | Both Option keys |

- Ghostty sets `TERM=xterm-ghostty`. Many remote hosts do not know this
  terminal type. `shell-integration-features = ssh-env` sets
  `TERM=xterm-256color` when you use `ssh` from Ghostty.
- The configuration keeps the Ghostty default font (JetBrains Mono). Ghostty
  includes the Nerd Font symbols, so prompt themes such as Powerlevel10k show
  their icons with no patched font. Add `font-family = Your Font` to use
  another font.
- Prompts with two lines, where the first line fills the full width, leave old
  prompt lines on the screen when you resize a Ghostty window or pane. A test
  with `zsh -f` and correct OSC 133 marks gave the same result, so the cause
  is in Ghostty 1.4.0, not in the prompt theme. With Powerlevel10k, use a
  one-line prompt (`p10k configure`).

## License

All files are licensed under the MIT License. See `LICENSE`.
