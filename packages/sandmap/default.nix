{
  lib,
  stdenv,
  fetchFromGitHub,
  makeWrapper,
  bash,
  coreutils,
  gawk,
  gnugrep,
  gnused,
  gnutar,
  gzip,
  nmap,
  xterm,
  proxychains,
}:
stdenv.mkDerivation {
  pname = "sandmap";
  version = "unstable-2024-11-19";

  src = fetchFromGitHub {
    owner = "trimstray";
    repo = "sandmap";
    rev = "5be99d4f225d7c703d0bfbd283b381a4758e0950";
    hash = "sha256-SL9KrSufJgd2cNHD+qixPY7Qkjj8LTIytlbCw68hvQ4=";
  };

  # The launcher resolves its data dirs from its own path and keeps logs, tmp
  # and reports next to them; the store is read-only and src/settings resets
  # PATH, so both need fixing for a wrapped build. See xdg.patch.
  patches = [ ./xdg.patch ];

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"/{bin,src,lib,etc,data,static,templates}
    install -m0755 bin/sandmap "$out/bin/sandmap"
    cp -r src/. "$out/src/"
    cp -r lib/. "$out/lib/"
    cp -r etc/. "$out/etc/"
    cp -r data/. "$out/data/"
    cp -r static/. "$out/static/"
    cp -r templates/. "$out/templates/"

    patchShebangs "$out/bin" "$out/lib" "$out/src"

    wrapProgram "$out/bin/sandmap" \
      --prefix PATH : ${
        lib.makeBinPath [
          bash
          coreutils
          gawk
          gnugrep
          gnused
          gnutar
          gzip
          nmap
          xterm
          proxychains
        ]
      }

    runHook postInstall
  '';

  meta = with lib; {
    description = "Network recon tool with 31 modules and 459 scan profiles (Nmap front-end)";
    homepage = "https://github.com/trimstray/sandmap";
    license = licenses.gpl3Plus;
    maintainers = [ ];
    mainProgram = "sandmap";
    platforms = platforms.linux;
  };
}
