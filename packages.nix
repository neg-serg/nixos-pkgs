# Auto-generated list of all vendored packages.
# Each is available via the overlay and as `packages.<system>.<name>`.
{ pkgs, inputs }:
let
  # The same wrapper the overlay applies (rust-pkgs lib/slim.nix).
  rustSlim = inputs.rust-pkgs.lib.slim;
  iosevkaNeg = pkgs.neg.iosevka-neg;
  # Standalone callers deliberately use the same base package set on both sides.
  # The NixOS host instead calls the helper with its module overlay's final/prev.
  hyprlandPlugins = import ./packages/hyprland-plugins/overlay.nix pkgs pkgs;
in
{
  albumdetails = pkgs.callPackage ./packages/albumdetails { };
  alkano-aio = pkgs.callPackage ./packages/alkano-aio { };
  andromeda-gtk-theme = pkgs.callPackage ./packages/andromeda-gtk-theme { };
  atrium = pkgs.callPackage ./packages/atrium { };
  audio-cpp = pkgs.callPackage ./packages/audio-cpp { };
  barnes-hut = pkgs.callPackage ./packages/barnes-hut { };
  brrtfetch = pkgs.callPackage ./packages/brrtfetch { };
  browser-use = pkgs.callPackage ./packages/browser-use { };
  camillaeq = pkgs.callPackage ./packages/camillaeq { };
  camillagui = pkgs.callPackage ./packages/camillagui { };
  consoleet-terminus = pkgs.callPackage ./packages/consoleet-terminus { };
  craft-anything = rustSlim (pkgs.callPackage ./packages/craft-anything { });
  dnsglobe = rustSlim (pkgs.callPackage ./packages/dnsglobe { });
  duf = pkgs.callPackage ./packages/duf { };
  elio = rustSlim (pkgs.callPackage ./packages/elio { });
  evangelion-gtk-theme = pkgs.callPackage ./packages/evangelion-gtk-theme { };
  exo = pkgs.callPackage ./packages/exo { exo-src = inputs.exo; };
  figcraft = rustSlim (pkgs.callPackage ./packages/figcraft { });
  flight-gtk-theme = pkgs.callPackage ./packages/flight-gtk-theme { };
  flow = pkgs.callPackage ./packages/flow { };
  ftlc = pkgs.callPackage ./packages/ftlc { };
  gcr-prompter-egui = pkgs.callPackage ./packages/gcr-prompter-egui {
    pinentryEgui = pkgs.neg.pinentry-egui;
  };
  geekbench-ai = pkgs.callPackage ./packages/geekbench-ai { };
  gituserchrome = pkgs.callPackage ./packages/gituserchrome { };
  gloview = hyprlandPlugins.gloview;
  gost-fonts = pkgs.callPackage ./packages/gost-fonts { };
  hdspeconf = pkgs.callPackage ./packages/hdspeconf { };
  hy3 = hyprlandPlugins.hy3;
  hymission = hyprlandPlugins.hymission;
  hypr-kdeconnect-fix = pkgs.callPackage ./packages/hypr-kdeconnect-fix { };
  hyprcapture = hyprlandPlugins.hyprcapture;
  hyprexpo = hyprlandPlugins.hyprexpo;
  hyprwindowshade = hyprlandPlugins.hyprwindowshade;
  hyprwinwrap = hyprlandPlugins.hyprwinwrap;
  hyprqt6engine = pkgs.callPackage ./packages/hyprqt6engine { };
  iosevka-neg-normal = iosevkaNeg.normal;
  iosevka-neg-quasi = iosevkaNeg.quasi;
  iosevka-neg-prop = iosevkaNeg.prop;
  iosevka-neg-nerd-font = iosevkaNeg.nerd-font;
  iosevka-neg-nerd-font-quasi = iosevkaNeg.nerd-font-quasi;
  iosevka-neg-nerd-font-prop = iosevkaNeg.nerd-font-prop;
  joern = pkgs.callPackage ./packages/joern { };
  linux-firmware-minimal = pkgs.callPackage ./packages/linux-firmware-minimal { };
  llama-cpp-inkling = pkgs.callPackage ./packages/llama-cpp-inkling { };
  llama-cpp-qwen4 = pkgs.callPackage ./packages/llama-cpp-qwen4 { };
  lsfg-vk = pkgs.callPackage ./packages/lsfg-vk { };
  matugen-themes = pkgs.callPackage ./packages/matugen-themes { };
  murglar = pkgs.callPackage ./packages/murglar { };
  neru = pkgs.callPackage ./packages/neru { };
  niri-screen-time = pkgs.callPackage ./packages/niri-screen-time { };
  nixard = pkgs.callPackage ./packages/nixard { };
  oaa = pkgs.callPackage ./packages/oaa-cli { };
  omniroute = pkgs.callPackage ./packages/omniroute { };
  outfit = pkgs.callPackage ./packages/outfit { };
  oldschool-pc-font-pack = pkgs.callPackage ./packages/oldschool-pc-font-pack { };
  open-audio-analyzer = pkgs.callPackage ./packages/open-audio-analyzer { };
  oryx = pkgs.callPackage ./packages/oryx { };
  ouch = pkgs.callPackage ./packages/ouch { };
  palettum = pkgs.callPackage ./packages/palettum { };
  periodic-table-cli = pkgs.callPackage ./packages/periodic-table-cli { };
  pinentry-egui = pkgs.callPackage ./packages/pinentry-egui { };
  proteinview = pkgs.callPackage ./packages/proteinview { };
  proxypilot = pkgs.callPackage ./packages/proxypilot { };
  pulsr = pkgs.callPackage ./packages/pulsr { };
  pw-audioshare = rustSlim (pkgs.callPackage ./packages/pw-audioshare { });
  pycamilladsp = pkgs.callPackage ./packages/pycamilladsp { };
  pycamilladsp-plot = pkgs.callPackage ./packages/pycamilladsp-plot { };
  rofi-config = pkgs.callPackage ./packages/rofi-config { };
  rustgis = pkgs.callPackage ./packages/rustgis { };
  segoe-ui = pkgs.callPackage ./packages/segoe-ui { };
  sandmap = pkgs.callPackage ./packages/sandmap { };
  sidecar = pkgs.callPackage ./packages/sidecar { };
  skwd = pkgs.callPackage ./packages/skwd {
    skwd-src = inputs.skwd;
    skwd-daemon = inputs.skwd-daemon.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
  snd-hdspe = pkgs.callPackage ./packages/snd-hdspe { kernel = pkgs.linuxPackages.kernel; };
  sola-mpd = pkgs.callPackage ./packages/sola-mpd { };
  solarust = pkgs.callPackage ./packages/solarust { };
  solidcraft = rustSlim (pkgs.callPackage ./packages/solidcraft { });
  sonda = rustSlim (pkgs.callPackage ./packages/sonda { });
  sqlit = pkgs.callPackage ./packages/sqlit { inherit inputs; };
  sqlitecpp = pkgs.callPackage ./packages/sqlitecpp { };
  swayimg = pkgs.callPackage ./packages/swayimg { };
  switch-to-configuration-ng = pkgs.switch-to-configuration-ng;
  talktype = pkgs.callPackage ./packages/talktype { inherit inputs; };
  termeverything = pkgs.callPackage ./packages/termeverything { };
  terrascope = pkgs.callPackage ./packages/terrascope { };
  tewi = pkgs.callPackage ./packages/tewi { };
  titus = pkgs.callPackage ./packages/titus { };
  tmd-top = pkgs.callPackage ./packages/tmd-top { };
  ttf-code2000 = pkgs.callPackage ./packages/ttf-code { variant = "ttf-code2000"; };
  ttf-code2001 = pkgs.callPackage ./packages/ttf-code { variant = "ttf-code2001"; };
  ttf-code2002 = pkgs.callPackage ./packages/ttf-code { variant = "ttf-code2002"; };
  ttf-code20x3 = pkgs.callPackage ./packages/ttf-code { variant = "ttf-code20x3"; };
  topowall = rustSlim (pkgs.callPackage ./packages/topowall { });
  tubetui = pkgs.callPackage ./packages/tubetui { };
  tuigram = pkgs.callPackage ./packages/tuigram { };
  uutils-sort = pkgs.callPackage ./packages/uutils-sort { };
  vicinae = import ./packages/vicinae/override.nix pkgs;
  vivaldi-fixed = pkgs.callPackage ./packages/vivaldi { };
  vsncnn = pkgs.callPackage ./packages/vsncnn { };
  waves = pkgs.callPackage ./packages/waves { };
  waylandar = pkgs.callPackage ./packages/waylandar { inherit inputs; };
  wiremix = pkgs.callPackage ./packages/wiremix { };
  wl = pkgs.callPackage ./packages/wl { inherit inputs; };
  zsh-native-syntax = pkgs.callPackage ./packages/zsh-native-syntax { };
}
