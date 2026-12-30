{
  lib,
  stdenv,
  fetchzip,
  autoPatchelfHook,
}:

# Prebuilt release binary from github:polblancoo/tubetui. It resolves mpv,
# ffmpeg and yt-dlp from the runtime PATH (kept unwrapped so mpv does not pull
# in yt-dlp and deno + rusty-v8).
stdenv.mkDerivation {
  pname = "tubetui";
  version = "0.13.16";

  src = fetchzip {
    # Release tarball (fetchzip verifies the unpacked tree hash).
    url = "https://github.com/polblancoo/tubetui/releases/download/v0.13.16/tubetui-x86_64-linux.tar.gz";
    hash = "sha256-54raeeUM4t5yhcRP6V3lfFHfdJoWsAHqmivLk2zZ3LE=";
  };

  nativeBuildInputs = [
    autoPatchelfHook # patch the prebuilt ELF interpreter and RUNPATH
  ];

  buildInputs = [
    stdenv.cc.cc.lib # C++ runtime expected by the prebuilt binary
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 "$src/tubetui" "$out/bin/tubetui"
    runHook postInstall
  '';

  meta = {
    description = "YouTube in the terminal: tabs, embedded kitty video, subscriptions, downloads, SponsorBlock";
    homepage = "https://github.com/polblancoo/tubetui";
    license = lib.licenses.agpl3Only;
    mainProgram = "tubetui";
    platforms = lib.platforms.linux;
  };
}
