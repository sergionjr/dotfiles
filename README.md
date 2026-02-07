# Dotfiles

Personal terminal configuration files including tmux, ghostty, nvim, and opencode.

## Setup

```bash
# Tmux
cp tmux/.tmux.conf ~/.tmux.conf

# Ghostty
mkdir -p ~/.config/ghostty
cp ghostty/config ~/.config/ghostty/config

# Neovim
cp -r nvim ~/.config/nvim

# Opencode
mkdir -p ~/.config/opencode
cp opencode/package.json ~/.config/opencode/
cd ~/.config/opencode && bun install
```
