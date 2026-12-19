{ pkgs, ... }:

let
  finderListView = "Nlsv";
in

{
  nix.enable = true;
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "x86_64-darwin";

  system.primaryUser = "rutomo";
  users.users.rutomo = {
    home = "/Users/rutomo";
  };
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      _HIHideMenuBar = true;
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = finderListView;
    finder.CreateDesktop = false;
    trackpad.Clicking = true;
  };
  fonts.packages = [
    pkgs.nerd-fonts.hack
  ];
  nix-homebrew = {
    enable = true;
    user = "rutomo";
    autoMigrate = true;
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    taps = [
      "fluxcd/tap"
      "jorgelbg/tap"
      "siderolabs/tap"
    ];
    brews = [
      "actionlint"
      "age"
      "autoconf"
      "bitwarden-cli"
      "brotli"
      "bzip2"
      "c-ares"
      "ca-certificates"
      "coreutils"
      "curl"
      "derailed/k9s/k9s"
      "flux"
      "gettext"
      "gh"
      "git"
      "gmp"
      "gnupg"
      "gnutls"
      "gpgme"
      "herdr"
      "icu4c@77"
      "kubeconform"
      "kubectl-cnpg"
      "kubernetes-cli@1.34"
      "kubeseal"
      "libassuan"
      "libevent"
      "libgcrypt"
      "libgpg-error"
      "libidn2"
      "libksba"
      "libnghttp2"
      "libssh2"
      "libtasn1"
      "libtommath"
      "libunistring"
      "libusb"
      "libuv"
      "lz4"
      "m4"
      "nettle"
      "npth"
      "openssl@3"
      "p11-kit"
      "pcre2"
      "pinentry"
      "pkgconf"
      "pyenv"
      "readline"
      "rtmpdump"
      "shellcheck"
      "skopeo"
      "sops"
      "sqlite"
      "talosctl"
      "tcl-tk"
      "unbound"
      "xz"
      "zlib"
      "zstd"
    ];
    casks = [
      "wezterm"
      "claude-code"
      "podman-desktop"
    ];
  };
}
