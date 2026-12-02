# vicinae — MANUALLY PINNED: version and behavior are controlled here, not by
# nixpkgs. nixpkgs updates will NOT touch this package. To bump: update
# version/src hash (+ apiDeps/extensionManagerDeps) and re-verify that all
# patches apply (git clone --branch v<X> ... && patch -p1 --dry-run).
prev:
let
  src = prev.fetchFromGitHub {
    owner = "vicinaehq";
    repo = "vicinae";
    tag = "v0.30.0";
    hash = "sha256-uZYp/eYUhO9udRfE2hLf/+zl4tEY49EzqBwH5IH8BF8=";
  };
in
prev.vicinae.overrideAttrs (old: {
  version = "0.30.0";
  inherit src;
  # Tab/Shift+Tab walk the item list (launcher-menu style: grids step
  # across a row and spill onto the next one), work window-wide via a
  # fallback in LauncherWindow, navigate the open action stack, accept the
  # highlighted completion and keep an emacs kill ring in the search input
  # (C-d/C-k/C-u/C-w/C-y); Ctrl+C dismisses. The keybinding patch makes the
  # list navigation chords hybrid — emacs C-n/C-p/C-Alt-b/f and vim
  # C-j/C-k/C-h/C-l both work in one launcher. The QML patches target the
  # LauncherPage's view (root.commandView), not the page wrapper — ported
  # to v0.30.0 (SearchBar's dismiss goes through Launcher.nav; the generic
  # `Nav` singleton no longer exists). The dmenu patch keeps
  # the `vicinae dmenu` picker alive across focus changes and resolves the
  # CLI request when the window closes (upstream issue #1827). The lusty
  # patch ranks the root search with the lusty-fuzzy crate's matcher
  # (ported to src/lib/fuzzy/include/fuzzy/lusty.hpp) instead of fzf's v2
  # scorer, so the pickers, the tray and the launcher rank identically.
  # The clipboard patch keeps the selection a paste from the history just
  # wrote on the clipboard: upstream restores the previous selection 800 ms
  # later, so a second paste yields the old content (vicinaehq/vicinae#2133).
  patches = (old.patches or [ ]) ++ [
    ./patches/vicinae-tab-qml.patch
    ./patches/vicinae-hybrid-keys.patch
    ./patches/vicinae-dmenu-fix.patch
    ./patches/vicinae-lusty-search.patch
    ./patches/vicinae-clipboard-paste-restore.patch
  ];
  apiDeps = prev.fetchNpmDeps {
    src = "${src}/src/typescript/api";
    hash = "sha256-4FEaBDJK9abcgz+vptuL4wQ8zhp+wpLbbR4Y79BVhEg=";
  };
  extensionManagerDeps = prev.fetchNpmDeps {
    src = "${src}/src/typescript/extension-manager";
    hash = "sha256-pEgqFgvdz7Bcc+LznCI+KlD1XEfUuWFWjS24MJ7sx3k=";
  };
  cmakeFlags =
    builtins.filter (f: f != "-DINSTALL_BROWSER_NATIVE_HOST:STRING=OFF") (old.cmakeFlags or [ ])
    ++ [ "-DINSTALL_BROWSER_NATIVE_HOST:STRING=ON" ];
})
