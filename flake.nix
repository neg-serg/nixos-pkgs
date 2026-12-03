{
  description = "neg-serg's custom NixOS packages";

  inputs = {
    # Pinned to the revision /etc/nixos runs, so a standalone build here and the
    # host build resolve to the same derivations. A consumer overrides it with
    # `inputs.neg-pkgs.inputs.nixpkgs.follows = "nixpkgs"` (the host does).
    # Keep it in step with the host: bump both in one change (`nix flake lock
    # --update-input nixpkgs` here, `just bump-own` there), so a recipe that only
    # evaluates on one side is caught before either pin moves on alone.
    nixpkgs.url = "github:NixOS/nixpkgs/113c61690ba6e41a3ad5d24e97c0e34f87667543";

    # External flake-based packages
    skwd = {
      url = "github:liixini/skwd";
      flake = false;
    };
    skwd-daemon = {
      url = "github:liixini/skwd-daemon";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    exo = {
      url = "github:debuggyo/Exo";
      flake = false;
    };
    rsmetrx = {
      url = "github:neg-serg/rsmetrx";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    talktype = {
      url = "github:lmacan1/talktype";
      flake = false;
    };
    sqlit = {
      url = "github:Maxteabag/sqlit";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wl = {
      url = "github:neg-serg/wl";
      flake = false;
    };
    # Waylandar (the standalone Quickshell calendar/dashboard) ships as a flake
    # and its recipe copies the whole source tree; the host makes this follow
    # its own `waylandar` input, so the standalone and host builds see one pin.
    waylandar = {
      url = "github:samjoshuadud/waylandar/b46d5c348f846ca489071f2d271312ea35c019b4";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The Rust crates' repository: its lib carries the slimming wrapper
    # (`lib.slim`) that the moved Rust packages use, so the sizes stay what the
    # host measured. The host makes this follow its own rust-pkgs input.
    rust-pkgs = {
      url = "github:neg-serg/rust-pkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      supportedSystems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      mkPkgs =
        system:
        import nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [ self.overlays.default ];
        };
    in
    {
      packages = forAllSystems (
        system:
        import ./packages.nix {
          pkgs = mkPkgs system;
          inherit inputs;
        }
      );
      # The patched switch binary carries a shell fingerprint program that runs
      # as root during activation; the guard pins its reviewed contract without
      # needing the nixpkgs source (see packages/switch-to-configuration-ng).
      checks = forAllSystems (
        system:
        let
          pkgs = mkPkgs system;
        in
        {
          # The patch path is passed explicitly: a single-file store copy of the
          # script would not carry the patch next to it.
          switch-patch-guard = pkgs.runCommand "check-switch-patch-guard" {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.gnugrep
            ];
          } ''
            bash ${./packages/switch-to-configuration-ng/check-patch.sh} \
              ${./packages/switch-to-configuration-ng/switch-to-configuration-ng-skip-unchanged-user-switch.patch}
            touch $out
          '';
        }
      );
      overlays.default = import ./overlay.nix inputs;
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);
    };
}
