# dotfiles

My personal configuration files.

## Install

```sh
# Herdr writes its own state next to its config. Create these folders first
# so Stow links only the config files inside them, not the whole folders.
mkdir -p ~/.config/herdr ~/.config/herdr-app/themes
stow .
```

Rex can't read app settings from its config file yet. To apply mine on a new Mac:

1. In Rex, import `~/.config/rex/themes/Catppuccin Mocha` from
   **Settings > Themes > Import Theme**.
2. Run **Apply App Settings** from the command palette.

> [!IMPORTANT]
> If I discover that I have accidentally published sensitive information,
> I will have to rewrite the history of this repository and force push.
