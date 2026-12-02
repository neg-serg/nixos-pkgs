# HyprCapture is the compositor half of a screenshot/recording overlay:
# frozen-compositor artifacts, region/window/scrolling capture, annotation,
# pinning and recording with sound. Upstream ships nix/package.nix, and the
# release tag names the Hyprland ABI it targets: v0.6.0-v0.57.0 targets 0.57.0.
#
# Evaluate the recipe from the pinned checkout so its ../cmake and
# ./aec-sources.json references resolve in the store. Besides the plugin it
# builds the private gain-map HEIC codec, the DTLN TFLite AEC runtime and the
# pinned models, and embeds $out/bin/hyprcapture-ui through
# builtins.placeholder instead of resolving the helper through PATH.
#
# Keep final and prev as explicit caller-supplied package sets. The NixOS
# plugin overlay calls this as `final prev`, while the base flake package uses
# `pkgs pkgs`; the two existing derivations intentionally remain distinct.
# lua5_5 is the interpreter the session's Hyprland links; allowAliases=false
# rejects the unversioned `lua` alias.
final: prev:
let
  src = final.fetchFromGitHub {
    owner = "gfhdhytghd";
    repo = "HyprCapture";
    rev = "v0.6.0-v0.57.0";
    hash = "sha256-M3YB76XNiuN37ARgicl5ImEhiRHgNvxWu9OtxyhunsI=";
  };
in
final.callPackage "${src}/nix/package.nix" {
  inherit src;
  lua = final.lua5_5;
  # The NixOS overlay narrows its final hyprlandPlugins to the ported set via
  # intersectAttrs, so the helper lives in the previous set. The flake caller
  # deliberately passes its own unchanged set here.
  hyprlandPlugins = prev.hyprlandPlugins;
}
