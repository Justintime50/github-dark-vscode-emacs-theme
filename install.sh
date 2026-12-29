#!/bin/bash

THEMES_DIRECTORY="$HOME/.emacs.d/themes"
THEME_FILE="github-dark-vscode-theme.el"

main() {
    echo "Installing $THEME_FILE..."
    install_theme || return $?
    echo "Theme installed!"
}

install_theme() {
    mkdir -p "$THEMES_DIRECTORY"
    local tmp="$THEMES_DIRECTORY/.$THEME_FILE.tmp"
    if ! curl -fLJs https://raw.githubusercontent.com/Justintime50/github-dark-vscode-emacs-theme/main/"$THEME_FILE" >"$tmp"; then
        rm -f "$tmp"
        return 1
    fi
    mv -f "$tmp" "$THEMES_DIRECTORY/$THEME_FILE"
}

main
