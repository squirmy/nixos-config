{
  lib,
  config,
  pkgs,
  ...
}: let
  configDir = "${config.nix-machine.homeDirectory}/.config/nixos-config/configuration/terminal";
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  wezterm = pkgs.wezterm;
  ghostty = pkgs.ghostty-bin;
  tmux = pkgs.tmux.overrideAttrs (oldAttrs: {
    buildInputs = (oldAttrs.buildInputs or []) ++ [pkgs.jemalloc];
    configureFlags = (oldAttrs.configureFlags or []) ++ ["--enable-jemalloc"];
  });
in
  lib.mkIf config.squirmy.terminal.enable {
    # Don't use home manager's "programs" for some packages so that we can
    # specify the configuration explicitly.
    home.packages =
      [
        pkgs.fd
        pkgs.gitmux
        pkgs.gum
        pkgs.nodejs_24
        pkgs.pure-prompt
        pkgs.ripgrep
        pkgs.sesh
        tmux
        pkgs.tree-sitter
        pkgs.yq-go
        pkgs.go

        # nil
        # NIx Language server, an incremental analysis assistent for writing in Nix.
        # https://github.com/oxalica/nil
        pkgs.nil

        # Alejandra
        # The Uncompromising Nix Code Formatter
        # https://github.com/kamadorueda/alejandra
        pkgs.alejandra

        # shellcheck
        # ShellCheck, a static analysis tool for shell scripts
        # https://github.com/koalaman/shellcheck
        pkgs.shellcheck

        pkgs.dprint
      ]
      ++ lib.optionals isDarwin [
        wezterm
        ghostty
      ];

    # /nix/store is flagged by compinit's insecure-directory check because it
    # isn't owned/writable like a typical system dir, but that's a false
    # positive under Nix — pass -u to trust it instead of prompting every time.
    programs.zsh.completionInit = lib.mkIf config.nix-machine.shells.zsh.enable ''
      autoload -U compinit && compinit -u
    '';

    programs.zsh.initContent = lib.mkIf config.nix-machine.shells.zsh.enable (''
        # emacs key bindings
        bindkey -e
      ''
      + lib.optionalString isDarwin ''
        # wezterm
        source "${wezterm}/etc/profile.d/wezterm.sh"
      ''
      + ''
        # pure-prompt
        fpath+=(${pkgs.pure-prompt})
        prompt off
        autoload -U promptinit; promptinit
        PURE_GIT_PULL=0
        prompt pure
      '');

    # direnv
    # unclutter your .profile
    # https://direnv.net
    # Why: Initialize the environment when changing into a directory.
    programs.direnv = {
      enable = true;
      enableZshIntegration = config.nix-machine.shells.zsh.enable;
    };

    # fzf
    # 🌸 A command-line fuzzy finder
    # https://github.com/junegunn/fzf
    # Why: Handy for searching through history for past commands
    programs.fzf = {
      enable = true;
      enableZshIntegration = config.nix-machine.shells.zsh.enable;
    };

    # nvim
    # Vim-fork focused on extensibility and usability
    # https://github.com/neovim/neovim
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = true;
      vimdiffAlias = true;
      sideloadInitLua = true;
      withRuby = false;
      withPython3 = false;
    };

    # zoxide
    # A smarter cd command. Supports all major shells.
    # https://github.com/ajeetdsouza/zoxide
    # Why: Easily switch between the most frequently used directories.
    programs.zoxide = {
      enable = true;
      enableZshIntegration = config.nix-machine.shells.zsh.enable;
      options = ["--cmd" "cd"];
    };

    # Configuration files for development tools
    home.file.".config/tmux".source = config.lib.file.mkOutOfStoreSymlink "${configDir}/tmux";
    home.file.".config/nvim".source = config.lib.file.mkOutOfStoreSymlink "${configDir}/nvim";
    home.file.".config/wezterm".source = config.lib.file.mkOutOfStoreSymlink "${configDir}/wezterm";
    home.file.".config/ghostty" = lib.mkIf isDarwin {source = config.lib.file.mkOutOfStoreSymlink "${configDir}/ghostty";};
    home.file.".config/hammerspoon" = lib.mkIf isDarwin {source = config.lib.file.mkOutOfStoreSymlink "${configDir}/hammerspoon";};

    # XDG Base Directory spec: user-local binaries (e.g. cursor agent installed via curl)
    home.sessionPath = ["$HOME/.local/bin"];

    # Colorize ls on macos
    home.sessionVariables = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {CLICOLOR = "1";};
  }
