{
  lib,
  buildGoModule,
  fetchFromGitHub,
  hyprland,
  makeWrapper,
}:
buildGoModule rec {
  pname = "niri-screen-time";
  version = "unstable-2026-09-02";

  src = fetchFromGitHub {
    owner = "probeldev";
    repo = "niri-screen-time";
    rev = "147fdc3837b79dfadb54d31a236ede6a6e4fba1a";
    hash = "sha256-LHItt1NLxoWJeyTAsLc7qi3kFzip+Kl6bO53g20zS8I=";
  };

  vendorHash = "sha256-9y1F2ZrmpiQJ9ZTq9SoRE2PxR65DDNCeBKf4M0HUQC4=";

  # The first patch survives stalled Hyprland IPC without piling up children.
  # The second subscribes to native focus/title events: 200 ms accounting records
  # stay local, while hyprctl runs on events and a 30 s reconciliation only.
  # Closed or unavailable event sockets fall back to the safe polling path.
  # The third patch cancels the native watcher on every fallback, including an
  # initial activewindow IPC failure, so no goroutine/socket is left unread.
  patches = [
    ./daemon-survive-ipc-stalls.patch
    ./hyprland-event-driven-sampling.patch
    ./hyprland-event-watch-cancel.patch
  ];

  # Exercise local accounting, event refreshes and native socket framing.
  doCheck = true;

  nativeBuildInputs = [ makeWrapper ];

  # Event refreshes and the polling fallback shell out to `hyprctl activewindow`.
  # systemd user services run with a minimal PATH, so hyprland's bin dir is baked
  # into the wrapper instead of relying on the session environment.
  postFixup = ''
    wrapProgram $out/bin/niri-screen-time --prefix PATH : ${lib.makeBinPath [ hyprland ]}
  '';

  meta = lib.mkMeta {
    description = "Screen time tracker by window class/title for Wayland compositors (niri, Hyprland)";
    homepage = "https://github.com/probeldev/niri-screen-time";
    license = lib.licenses.mit;
    mainProgram = "niri-screen-time";
  };
}
