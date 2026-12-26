{
  description = "Rexiel Scarlet's Flake";

  # In search of beauty I found simplicity.
  outputs = {
    self,
    nixpkgs,
    systems,
    ...
  } @ inputs: let
    inherit (nixpkgs.lib) genAttrs filesystem nixosSystem toLower;

    pkgsOf = nixpkgs.legacyPackages;
    eachSystem = genAttrs (import systems);

    hosts = ["Aphrodite" "Flora" "Persephone" "Seraphine"];
  in {
    formatter = eachSystem (system: self.legacyPackages.${system}.irminsul);

    devShells = eachSystem (system: {
      default = pkgsOf.${system}.callPackage ./flake/devshell.nix {
        inherit (self.legacyPackages.${system}) irminsul;
      };
    });

    legacyPackages = eachSystem (system:
      filesystem.packagesFromDirectoryRecursive {
        inherit (pkgsOf.${system}) newScope callPackage;
        directory = ./pkgs;
      });

    packages = eachSystem (system: let
      inherit (inputs.self.legacyPackages.x86_64-linux.drover) wrapWithDrover;
      pkgs = pkgsOf.${system};
      stp = inputs.stash.packages.${system}.default;
    in {
      hjem-cli = inputs.hjem.packages.${system}.hjem;
      equibop = wrapWithDrover pkgs.equibop;

      xvim = pkgs.callPackage ./flake/packages/xvim {
        inherit (self.legacyPackages.${system}) sources;
        mnw = inputs.mnw.lib;
      };

      slimv = pkgs.callPackage ./flake/packages/slimv {};

      nib = inputs.nib-lsp.packages.${system}.default;

      # Yes, do not question how I ended up on Emacs after over 5 years of gooning to vim
      emacs = pkgs.callPackage ./flake/packages/emacs {
        inherit (self.packages.${system}) nib;
      };

      stash = pkgs.symlinkJoin {
        inherit (stp) meta version pname;
        paths = [stp];
        postBuild = ''
          rm $out/bin/wl-copy
          rm $out/bin/wl-paste
        '';
      };
    });

    nixosModules = {
      kurukuruDM = {
        lib,
        config,
        ...
      }: let
        inherit (config.nixpkgs.hostPlatform) system;
      in {
        imports = [./flake/nixosModules/kurukuruDM.nix];
        programs.kurukuruDM.package = lib.mkDefault self.legacyPackages.${system}.kurukurubar;
      };
      default = self.nixosModules.kurukuruDM;
    };

    nixosConfigurations = genAttrs hosts (hostName:
      nixosSystem {
        modules = [./modules/hosts/${toLower hostName}.nix];
        specialArgs = {inherit inputs;};
      });

    paths = {
      dots = ./dots;
      secrets = ./secrets;
      patches = ./patches;
    };
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:nix-systems/x86_64-linux";
    crane.url = "github:ipetkov/crane";
    mnw.url = "github:Gerg-L/mnw";
    # rexies-nix-templates.url = "git+https://iris.radicle.network/z3NZwrezFXNuUTHfazunz9BTygnHF";
    nixos-wsl = {
      url = "github:nix-community/nixos-wsl";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-compat.follows = "";
    };
    hjem-impure = {
      url = "github:Rexcrazy804/hjem-impure";
      inputs.nixpkgs.follows = "";
      inputs.hjem.follows = "";
    };
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    booru-hs = {
      url = "github:Rexcrazy804/booru.hs";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.systems.follows = "systems";
    };
    stash = {
      url = "github:notashelf/stash";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.crane.follows = "crane";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hs-todo = {
      url = "github:Rexcrazy804/haskell-todo";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.systems.follows = "systems";
    };
    nib-lsp = {
      url = "github:manic-systems/nib";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
