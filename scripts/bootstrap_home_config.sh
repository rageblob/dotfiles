#!/usr/bin/env bash
# This script bootstraps ~/.config, ~/.zshrc and ~/bin/ on a fresh host system

# script variables
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CFG_DIR="$(cd -- "$SCRIPT_DIR/../cfg" && pwd)"
BIN_DIR="$(cd -- "$SCRIPT_DIR/../bin" && pwd)"
ZSHRC="$HOME/.zshrc"
ZSH_CFG_DIR="$(cd -- "$SCRIPT_DIR/../cfg/shell" && pwd)"
HOMEBREW_CONFIG_STRING='export HOMEBREW_CASK_OPTS="--appdir=~/Applications"'

# ensure Homebrew installation settings
grep -Fq -- "$HOMEBREW_CONFIG_STRING" "$ZSHRC" || echo "$HOMEBREW_CONFIG_STRING" >> "$ZSHRC"

# link tool configs
(
  cd "$HOME/.config" || exit 1
  echo "Now configuring ~/.config/ ..."
  for TOOL in "$CFG_DIR"/*/; do
    [[ -d "$TOOL" ]] || continue
    # distill individual folder name string
    TARGET=${TOOL%/}
    TARGET=${TARGET##*/}
    # Preserve existing config folders, files, and symlinks.
    if [[ ! -e "$TARGET" && ! -L "$TARGET" ]]; then
      ln -s "$TOOL" "$TARGET"
    fi
  done
)

# scripts in ~/bin/
(
  cd "$HOME/bin" &>/dev/null || mkdir -p "$HOME/bin"; cd "$HOME/bin"
  echo "Now configuring ~/bin/ ..."
  for SCRIPT in "$BIN_DIR"/*; do
    SCRIPT_NAME=${SCRIPT##*/}
    [[ ! -e "$SCRIPT_NAME" && ! -L "$SCRIPT_NAME" ]] || continue
    ln -s "$SCRIPT" "$SCRIPT_NAME"
  done
)

# zshrc
PATH_EXPANSION_STATEMENT='export PATH="$PATH:$HOME/bin"'
SOURCE_STATEMENT="source $HOME/.zshrc_custom"
ZSH_SETTINGS_STRING=$(cat <<'EOF' | sed 's/^ *//'
  export ZSH="$HOME/.oh-my-zsh"
  ZSH_THEME="robbyrussell"
  plugins=(git)
  source $ZSH/oh-my-zsh.sh
EOF
)
(
  cd "$HOME/.config/shell" || exit 1
  echo "Now configuring ~/.zshrc ..."
  grep -qF -- "$ZSH_SETTINGS_STRING" "$ZSHRC" ||
    printf "%s\n" "$ZSH_SETTINGS_STRING" >> "$ZSHRC"
  grep -qF -- "$PATH_EXPANSION_STATEMENT" "$ZSHRC" ||
    printf "%s\n" "$PATH_EXPANSION_STATEMENT" >> "$ZSHRC"
  for FILE in "$ZSH_CFG_DIR"/*; do
    grep -qF -- "$FILE" "$ZSHRC" || echo "source $FILE" >> "$ZSHRC"
  done
  # add custom zshrc to regular zshrc
  grep -qF -- "$SOURCE_STATEMENT" "$ZSHRC" ||
    printf "%s\n" "$SOURCE_STATEMENT" >> "$ZSHRC"
)
