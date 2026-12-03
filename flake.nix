{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";
    nix-machine.url = "github:squirmy/nix-machine";
    nix-machine.inputs.nixpkgs.follows = "nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";

    # Used in the pre-commit hook
    devshell.url = "github:numtide/devshell";
    devshell.inputs.nixpkgs.follows = "nixpkgs";
    flake-root.url = "github:srid/flake-root";
    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";
    pre-commit-hooks-nix.url = "github:cachix/pre-commit-hooks.nix";
    pre-commit-hooks-nix.inputs.nixpkgs.follows = "nixpkgs";

    vscodes.url = "github:jcszymansk/vscodes";
    vscodes.inputs.nixpkgs.follows = "nixpkgs";
    vscodes.inputs.homeManager.follows = "home-manager";

    fenix.url = "github:nix-community/fenix";
    fenix.inputs.nixpkgs.follows = "nixpkgs";

    nixpkgs-gitui.url = "github:NixOS/nixpkgs/c9bd50a653957ee895ff8b6936864b7ece0a7fb6";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["aarch64-darwin" "x86_64-linux"];
      imports = [
        inputs.devshell.flakeModule
        inputs.treefmt-nix.flakeModule
        inputs.flake-root.flakeModule
        inputs.pre-commit-hooks-nix.flakeModule
        inputs.nix-machine.flakeModule
        ./configuration
        ./devshell.nix
      ];

      nix-machine.macos."Adams-MBP" = {
        nix-machine = {
          username = "squirmy";
          homeDirectory = "/Users/squirmy";
          nixpkgs.hostPlatform = "aarch64-darwin";
          shells.zsh.enable = true;
          trampoline.enable = false;
        };

        squirmy = {
          fonts.enable = true;
          git = {
            enable = true;
            userName = "Adam Woods";
            userEmail = "squirmy.dev@gmail.com";
          };
          github.identities = {
            squirmy.pubkey = ''
              sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIHCLOWFkP2PPSxQ3KjCHe2BJTEVfPJ+aQJ6YRMbQeGafAAAABHNzaDo= ssh:
            '';
            awoods-tw = {
              pubkey = ''
                sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIOs6RqFezEKvbzyynXLfMTXnXN3rciD6UHR66UfQ0cIWAAAABnNzaDp0dw== ssh:tw
              '';
              directories = ["tw"];
            };
            awoods-js = {
              pubkey = ''
                sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAX72O3FL+7vlInKzfRr4tup8sH0Rgo02b73npbmWCQOAAAABnNzaDpqcw== ssh:js
              '';
              directories = ["js"];
            };
          };
          yubikey.enable = true;
          ssh.enable = true;
          terminal.enable = true;
          vscode.enable = true;
          zoom.enable = true;
          homebrew.enable = true;
          _1blocker.enable = true;
          _1password.enable = true;
          darkroom.enable = true;
          slack.enable = true;
          macos.enable = true;
          network.enable = true;
          experiments.enable = true;
          ninetofive.enable = true;
          rider.enable = true;
        };
      };

      nix-machine.macos."Squirmy-MBP" = {
        nix-machine = {
          username = "squirmy";
          homeDirectory = "/Users/squirmy";
          nixpkgs.hostPlatform = "aarch64-darwin";
          shells.zsh.enable = true;
          trampoline.enable = false;
        };

        squirmy = {
          fonts.enable = true;
          git = {
            enable = true;
            userName = "Adam Woods";
            userEmail = "squirmy.dev@gmail.com";
          };
          github.identities.squirmy.pubkey = ''
            sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIHCLOWFkP2PPSxQ3KjCHe2BJTEVfPJ+aQJ6YRMbQeGafAAAABHNzaDo= ssh:
          '';
          yubikey.enable = true;
          ssh.enable = true;
          terminal.enable = true;
          vscode.enable = true;
          homebrew.enable = true;
          _1blocker.enable = true;
          _1password.enable = true;
          darkroom.enable = true;
          slack.enable = true;
          macos.enable = true;
          network.enable = true;
          experiments.enable = true;
        };
      };

      nix-machine.linux."Squirmy-WSL" = {
        nix-machine = {
          username = "nixos";
          homeDirectory = "/home/nixos";
          nixpkgs.hostPlatform = "x86_64-linux";
          shells.zsh.enable = true;
        };

        squirmy = {
          wsl.enable = true;
          git = {
            enable = true;
            userName = "Adam Woods";
            userEmail = "squirmy.dev@gmail.com";
          };
          github.identities.squirmy.pubkey = ''
            sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIHCLOWFkP2PPSxQ3KjCHe2BJTEVfPJ+aQJ6YRMbQeGafAAAABHNzaDo= ssh:
          '';
          ninetofive.enable = true;
          ssh.enable = true;
          terminal.enable = true;
          yubikey.enable = true;
        };
      };

      flake = {
        flakeModule = ./configuration;
      };
    };

  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
}
