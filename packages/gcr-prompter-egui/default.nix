{
  lib,
  stdenv,
  glib,
  gcr_3,
  pkg-config,
  pinentryEgui,
}:

stdenv.mkDerivation {
  pname = "gcr-prompter-egui";
  version = "0.1.0";
  src = ./gcr-prompter-egui.c;
  dontUnpack = true;

  buildInputs = [
    glib # GIO/GLib for the D-Bus prompter and child-process I/O
    gcr_3 # libgcr-base's GcrSystemPrompter protocol and secret exchange
  ];
  nativeBuildInputs = [ pkg-config ];

  buildPhase = ''
    runHook preBuild
    $CC -O2 -g -Wall -Wextra \
      -DPINENTRY_EGUI_PATH='"${lib.getExe pinentryEgui}"' \
      $(pkg-config --cflags gio-2.0 gcr-base-3) \
      -o gcr-prompter-egui $src \
      $(pkg-config --libs gio-2.0 gcr-base-3)
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 gcr-prompter-egui $out/bin/gcr-prompter-egui
    runHook postInstall
  '';

  meta = {
    description = "GcrSystemPrompter backend that renders prompts with pinentry-egui";
    mainProgram = "gcr-prompter-egui";
    platforms = lib.platforms.linux;
  };
}
