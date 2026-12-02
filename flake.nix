{
  description = "neg-serg's custom NixOS packages";

  inputs = {
    # Pinned to the revision /etc/nixos runs, so a standalone build here and the
    # host build resolve to the same derivations. A consumer overrides it with
    # `inputs.neg-pkgs.inputs.nixpkgs.follows = "nixpkgs"` (the host does).
    nixpkgs.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f";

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
      overlays.default = import ./overlay.nix inputs;
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);
    };
}
