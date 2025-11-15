# Minimal Runpod Config

Super minimal configuration for tmux, vim, and bash. Designed for ephemeral runpod instances where you want a semi-familiar CLI environment without heavy dependencies.

## Philosophy

- **Zero external dependencies** - No package managers, no plugins, no frameworks
- **Works everywhere** - Pure bash/vim/tmux configs
- **Root-friendly** - Designed for runpod's root environment (works for regular users too)
- **Minimal but comfortable** - Essential features only
- **Fast setup** - One command to get running

## What's Included

### `.vimrc`
- Line numbers (relative + absolute)
- Syntax highlighting
- Basic key mappings for buffer navigation
- Smart indentation
- System clipboard integration
- Vi-style line wrapping navigation
- Blank line deletion without yanking

### `.tmux.conf`
- Mouse support
- Vi mode for copy/paste
- Better prefix key (Ctrl-a)
- Intuitive pane splitting (| and -)
- Alt-arrow pane navigation (no prefix needed)
- Clean status bar
- Large scrollback buffer

### `.bashrc`
- Extended history (100k lines)
- Git branch in prompt (root-aware: red for root, green for users)
- Vi mode
- Useful aliases (ll, la, git shortcuts)
- Color support
- Case-insensitive tab completion

## Quick Start

### One-time setup (5 seconds)
```bash
git clone https://github.com/yourusername/runpod-config.git
cd runpod-config
./setup.sh
exec bash
```

### Daily usage
```bash
# Launch tmux
tmux

# Edit files with vim
vim myfile.py
```

## Key Bindings

### Vim
- `\l` - Toggle search highlighting
- `\n` - Toggle line numbers
- `\]` / `\[` - Next/previous buffer
- `gb` - List and switch buffers
- `F2` - Toggle paste mode

### Tmux
- `Ctrl-a` - Prefix key
- `Ctrl-a |` - Split vertically
- `Ctrl-a -` - Split horizontally
- `Alt-Arrow` - Navigate panes (no prefix!)
- `Ctrl-Arrow` - Resize panes
- `Ctrl-a r` - Reload config

### Bash
- `ll` - Long listing (newest last)
- `gs` - git status
- `gl` - git log (pretty)
- `mkcd dirname` - Make directory and cd into it
- Vi mode enabled (ESC for normal mode)

## Customization

These configs are intentionally minimal. Feel free to customize by editing the files directly. Since runpod instances are ephemeral, you can always re-clone and re-run setup.

## Why This Exists

Most dotfile repos are complex, personal, and contain sensitive information. This repo is:
- **Public-safe** - No secrets, no personal info
- **Runpod-optimized** - For ephemeral GPU instances
- **Minimal** - Just enough to be productive
- **Fast** - Quick clone and setup

## License

MIT - Use however you want
