{
  description = "Example nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs }:
  let
    configuration = { pkgs, ... }: {
      # List packages installed in system profile. To search by name, run:
      # $ nix-env -qaP | grep wget
      environment.systemPackages =
        [
          pkgs.cachix
          pkgs.chezmoi
          pkgs.devenv
          pkgs.just
          pkgs.protobuf
          pkgs.vim
        ];

      # Necessary for using flakes on this system.
      nix.settings.experimental-features = "nix-command flakes";

      nix.settings.trusted-users = [
        "root"
        "christoph"
      ];

      nix.linux-builder = {
        enable = true;
        # Anzahl parallel gebauter Derivationen auf dem Builder
        maxJobs = 4;
        config = {
          virtualisation = {
            # vCPUs der Builder-VM
            cores = 6;
            darwin-builder = {
              # Angaben in MiB
              diskSize = 50 * 1024;
              memorySize = 8 * 1024;
            };
          };
        };
      };

      # Enable alternative shell support in nix-darwin.
      # programs.fish.enable = true;

      # Set Git commit hash for darwin-version.
      system.configurationRevision = self.rev or self.dirtyRev or null;

      # Used for backwards compatibility, please read the changelog before changing.
      # $ darwin-rebuild changelog
      system.stateVersion = 6;

      # The platform the configuration will be used on.
      nixpkgs.hostPlatform = "aarch64-darwin";
    };
  in
  {
    # Build darwin flake using:
    # $ darwin-rebuild build --flake .#MacBook-Pro-Christoph
    darwinConfigurations."MacBook-Pro-Christoph" = nix-darwin.lib.darwinSystem {
      modules = [ configuration ];
    };
  };
}
