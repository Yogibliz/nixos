{
  pkgs,
  inputs,
  self,
  ...
}:
{
  # Packages stored alphabetiacally within categories
  home.packages =
    (with pkgs; [
      # CLI utilities
      antigravity-cli
      appimage-run
      awww
      bat
      cachix
      caelestia-cli
      calc
      ethtool
      eza
      fd
      fzf
      github-cli
      gnupg
      imv
      jq
      mesa-demos
      mmv
      proton-pass-cli
      ripgrep
      sops
      steam-run
      tack
      texliveFull
      tree
      time
      valgrind

      # Desktop Environment
      noctalia

      # Desktop apps
      ghostty
      heroic
      inkscape
      moonlight-qt
      osu-lazer-bin
      parted
      pwvucontrol
      sone
<<<<<<< HEAD
      stoat-desktop
=======
      thunderbird
      vscode
>>>>>>> 8a67d54 (thunderbird)
      qbittorrent
      zathura

      # Development
      gcc
      rustc
      cargo
      gnumake
      statix
      nix-index
      python313
      quickshell

      # LSPs
      nixd
      qt6.qtdeclarative
      clang-tools
      lua-language-server
      rust-analyzer
      pyright
      ruby-lsp
      vscode-langservers-extracted
      typescript-language-server

      # Media
      ani-cli
      ani-skip
      mpv
      mpvpaper
      ffmpeg

      # System
      adwaita-icon-theme
      btop
      networkmanagerapplet
      wl-clipboard
      xwayland-satellite
      zsh-autopair
      zsh-completions
      zsh-vi-mode
    ])
    ++ (builtins.attrValues self.packages.${pkgs.stdenv.hostPlatform.system});

}
