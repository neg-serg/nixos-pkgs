# nixos-pkgs

Standalone Nix flake for reusable packages consumed by [neg-serg/nixos-config](https://github.com/neg-serg/nixos-config).

## Usage

```nix
# flake.nix
{
  inputs.neg-pkgs.url = "github:neg-serg/nixos-pkgs";
  inputs.neg-pkgs.inputs.nixpkgs.follows = "nixpkgs";
  
  outputs = { nixpkgs, neg-pkgs, ... }: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      modules = [
        { nixpkgs.overlays = [ neg-pkgs.overlays.default ]; }
      ];
    };
  };
}
```

## Ownership and updating

This repository is the only writable source for the recipes stored here. The host consumes
`overlays.default`; do not synchronize copies in either direction with `git subtree`.

After publishing a change, update the host's `neg-pkgs` input with `just bump-own` in
`/etc/nixos`. The host owns its machine-specific overlays and fixes rather than keeping a second
copy of a package recipe.

## Packages moved from /etc/nixos

The Nix packages that used to live in the host configuration's `packages/`
directory (the fetch-and-wrap recipes for the small CLI/GUI tools) live in
`packages/` here and are wired in `overlays/migrated.nix`. `overlay.nix` returns
their top-level attribute names as well as the `neg` namespace, so a consumer
can address both. `lib/mkMeta.nix` and `lib/mkCraftApp.nix` are the shared
builders those package files use.
