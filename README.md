# dotfiles

Nix-darwin and home-manager configuration for the machine `Asuna`.

Apply it with `./rebuild.sh`.

`homebrew.onActivation.cleanup` is `zap`. A switch uninstalls every Homebrew formula and cask that is not declared in `configuration.nix`. Declare a package there before installing it with `brew`.
