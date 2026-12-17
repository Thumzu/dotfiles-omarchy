# dotfiles-omarchy

![Desktop with Neovim in herdr, fastfetch and btop, Jade Horse theme](showcase.png)

My Omarchy setup, managed with [yadm](https://yadm.io). Only files that differ
from Omarchy's defaults are tracked.

## Restore on a fresh install

Choose the **English (US) Dvorak** keyboard in the Omarchy installer. The layout
is a system setting in `/etc/vconsole.conf`, not a dotfile. To change it after
installing:

    sudo localectl set-x11-keymap us pc105 dvorak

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

   This also generates the fzf colors, so run it even if the theme already
   looks right.

8. Show the boot menu. Omarchy defaults to `timeout: 1` and `quiet: yes`, which
   leaves a black screen until a key is pressed. `/boot/limine.conf` is outside
   the home folder, so yadm does not track it:

       sudo cp /boot/limine.conf /boot/limine.conf.bak
       sudo sed -i -E 's/^quiet:.*/quiet: no/; s/^timeout:.*/timeout: 5/' /boot/limine.conf
       sudo grep -E '^(timeout|quiet):' /boot/limine.conf

   Expect `timeout: 5` and `quiet: no`, then reboot. Run this again if the menu
   disappears later, for example after `omarchy refresh limine`.

9. Set the time zone, which yadm does not track. The night light schedule follows
   it, and `Europe/London` handles the summer clock change:

       sudo timedatectl set-timezone Europe/London

10. Turn on the daily night light update, then reboot:

       systemctl --user daemon-reload
       systemctl --user enable nightlight-schedule.timer

11. Install the themed new tab page
    ([omarchy-newtab](https://github.com/Thumzu/omarchy-newtab)). Its
    `install.sh` adds the template and theme hook, so they are not tracked here:

        git clone git@github.com:Thumzu/omarchy-newtab.git ~/dev/omarchy-newtab
        ~/dev/omarchy-newtab/install.sh

    Then in Chrome open `chrome://extensions`, turn on Developer mode, click
    **Load unpacked** and choose `~/dev/omarchy-newtab/extension`.

12. Set the weather location for the bar with `omarchy weather location`. It
    is stored in `~/.local/state`, which yadm does not track.

13. Set up the keyboard remap for the FL-eSports CMK75 (it reports itself as
    "ROYUAN 2.4G Wireless Keyboard", USB ID `3151:4011`). My Lily58 does this in
    its own firmware, so the remap only matches the CMK75:

        omarchy pkg add keyd
        sudo install -d /etc/keyd
        sudo cp ~/.config/keyd/default.conf /etc/keyd/default.conf
        sudo systemctl enable --now keyd

    Caps Lock becomes Escape when tapped and Control when held, and Alt and Win
    swap so the Alt position is Super (Command). After editing the file, run
    `sudo keyd reload`.

## Check on new hardware

- `.config/hypr/monitors.lua` sets `DP-3` to 3840x2160 at 160Hz. Run
  `hyprctl monitors all` and adjust the output name and mode.

## What's here

| Path | Contents |
|---|---|
| `.zshrc` | Omarchy zsh setup, aliases (`y` opens yazi), vi mode, fzf theme colors |
| `.config/ghostty/config` | Omarchy's config, starting zsh, size 13 font, pointer hidden while typing |
| `.config/starship.toml` | Omarchy's prompt, showing the full path |
| `.config/xdg-terminals.list` | Ghostty as the default terminal |
| `.config/herdr/config.toml` | `ctrl+t` prefix, tmux-style keys |
| `.local/bin/herdr-sessionizer` | Pick a project with fzf and jump to its herdr workspace, creating it if needed |
| `.config/omarchy/themed/fzf.conf.tpl` | fzf colors that follow the Omarchy theme |
| `.config/nvim/` | Keymaps, options, Oil and bufferline on top of LazyVim, with noice, notifications, flash, neo-tree and other extras turned off. `Tab` accepts completions, with no preview text or trailing-space markers. JavaScript, TypeScript and GLSL language support. Markdown rendered with markview, with faint shading that follows the Omarchy theme |
| `.config/hypr/bindings.lua` | Mac-style tiling on Alt. Super+Backspace no longer toggles transparency |
| `.config/hypr/input.lua` | Mouse acceleration off (default speed), pointer stays visible and never warps |
| `.config/hypr/monitors.lua` | Monitor mode |
| `.config/hypr/workspace-wake-fix.lua` | Stops workspaces shifting up by one after sleep (the monitor disconnects during suspend). Loaded from `hyprland.lua`. Remove both once Omarchy fixes `monitor-workspaces.lua` |
| `.config/keyd/default.conf` | Copy of `/etc/keyd/default.conf` for the CMK75 keyboard (Caps Lock tap Escape / hold Control, Alt and Win swapped). keyd reads `/etc`, so copy it there |
| `.config/omarchy/shell.json` | Opaque bar, 12-hour clock, world clocks (London, Dubai, Tokyo, Los Angeles, New York), hidden dock with Folio, Chrome, Ghostty, Omacalc and Omawrite pinned |
| `.local/bin/nightlight-schedule` | Night light (4000K) from sunset to sunrise in London. Writes `hyprsunset.conf` |
| `.config/systemd/user/nightlight-schedule.*` | Updates those times daily |
| `.config/hypr/autostart.lua` | Updates them and starts night light at login |
| `.claude/settings.json` | Claude Code settings and status line |

## Keys

Windows key = Command, Alt key = Option.

| Keys | Action |
|---|---|
| `Alt+h/j/k/l` | Focus window |
| `Alt+Shift+h/j/k/l` | Swap window |
| `Alt+1..9` | Switch workspace (add `Shift` to move the window) |
| `Alt+Tab` | Previous workspace |
| `Alt+/` | Toggle split |

### Herdr

The prefix is `ctrl+t`. A herdr workspace is what a tmux session was.

| Keys | Action |
|---|---|
| `prefix+g` | Sessionizer: pick a project, jump to or create its workspace |
| `prefix+s` | Searchable list of everything, grouped by workspace (`/` searches) |
| `prefix+w` | Sidebar navigation |
| `Alt+Up/Down` | Previous / next workspace |
| `Alt+Left/Right` | Previous / next tab |
| `prefix+c` | New tab |
| `prefix+1..9` | Switch tab |
| `prefix+shift+c` | New workspace |
| `prefix+?` | All keybindings |

The sessionizer lists the folders in `~/dev` (or `$DEV_DIR`), plus `~/dev`
itself and `~/.config`.

## Day to day

    ys                  # status of tracked files
    ya <file>           # stage (required the first time for a new file)
    ycm "message"       # commit
    yp                  # push

Never add all of `~/.config` or anything in `~/.ssh`.
