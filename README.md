# dotfiles

My personal configuration files.

## Install

```sh
# Herdr writes its own state next to its config. Create these folders first
# so Stow links only the config files inside them, not the whole folders.
mkdir -p ~/.config/herdr ~/.config/herdr-app/themes
stow .
```

> [!IMPORTANT]
> If I discover that I have accidentally published sensitive information,
> I will have to rewrite the history of this repository and force push.
