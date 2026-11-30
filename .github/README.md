# dotfiles-omarchy

![Desktop with Neovim in herdr, fastfetch and btop, Jade Horse theme](showcase.png)

My Omarchy setup, managed with [yadm](https://yadm.io). Only files that differ
from Omarchy's defaults are tracked.

## Restore on a fresh install

1. Install the packages:

       omarchy pkg add ghostty omarchy-zsh yadm yazi

   Do **not** run `omarchy-setup-zsh`. It replaces `.bashrc`, and Ghostty and
   herdr already start zsh from their own configs.

2. Log in to GitHub (choose to generate a new SSH key):

       gh auth login --hostname github.com --git-protocol ssh --web

3. Set the git identity (it is not tracked here):

       git config --global user.name "Thumzu"
       git config --global user.email "<email>"

4. Clone:

       yadm clone git@github.com:Thumzu/dotfiles-omarchy.git

5. Omarchy's default files already exist, so yadm keeps them and shows them as
   modified. Review, then replace them with the versions from this repo:

       yadm status
       yadm diff
       yadm checkout -- "$HOME"

6. Log out and back in. Open Neovim once so plugins install.

7. Set the theme (it is not tracked here):

       omarchy theme set "Jade Horse"

## Check on new hardware

- `.config/hypr/monitors.lua` sets `DP-3` to 3840x2160 at 160Hz. Run
  `hyprctl monitors all` and adjust the output name and mode.

## What's here

| Path | Contents |
|---|---|
| `.zshrc` | Omarchy zsh setup, aliases (`y` opens yazi), vi mode |
| `.config/ghostty/config` | Omarchy's config, starting zsh, size 13 font, pointer hidden while typing |
| `.config/xdg-terminals.list` | Ghostty as the default terminal |
| `.config/herdr/config.toml` | `ctrl+t` prefix, tmux-style keys |
| `.config/nvim/` | Keymaps, options, Oil and bufferline on top of LazyVim |
| `.config/hypr/bindings.lua` | Mac-style tiling on Alt |
| `.config/hypr/input.lua` | Mouse acceleration off (default speed), pointer stays visible and never warps |
| `.config/hypr/monitors.lua` | Monitor mode |

## Keys

Windows key = Command, Alt key = Option.

| Keys | Action |
|---|---|
| `Alt+h/j/k/l` | Focus window |
| `Alt+Shift+h/j/k/l` | Swap window |
| `Alt+1..9` | Switch workspace (add `Shift` to move the window) |
| `Alt+Tab` | Previous workspace |
| `Alt+/` | Toggle split |

## Day to day

    ys                  # status of tracked files
    ya <file>           # stage (required the first time for a new file)
    ycm "message"       # commit
    yp                  # push

Never add all of `~/.config` or anything in `~/.ssh`.
