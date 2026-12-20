{
  jetbrains,
  makeBinaryWrapper,
  stdenv,
  fetchurl,
  lib,
  libGL,
  libvlc,
  copyDesktopItems,
  makeDesktopItem,
  unzip,
  udev,
}:

# Music streaming and downloader (github:badmannersteam/murglar-downloads).
# Upstream ships a prebuilt all-platforms jar; the desktop icon is extracted
# from the jar's compose resources.
stdenv.mkDerivation (finalAttrs: {
  pname = "murglar";
  version = "6.12.167";

  src = fetchurl {
    url = "https://github.com/badmannersteam/murglar-downloads/releases/download/Murglar-Desktop-${finalAttrs.version}/Murglar-Desktop-${finalAttrs.version}-all-platforms.jar";
    hash = "sha256-ynXklm/GhwczRxMlS2YlxsdJUWZHyPp+O63/rgRaTxg=";
  };

  nativeBuildInputs = [
    makeBinaryWrapper
    copyDesktopItems
    unzip
  ];

  dontUnpack = true;

  desktopItems = [
    (makeDesktopItem {
      name = "murglar";
      desktopName = "Murglar";
      exec = "murglar %u";
      icon = "murglar";
      comment = "Music streaming and downloader";
      categories = [
        "AudioVideo"
        "Audio"
      ];
      mimeTypes = [ "x-scheme-handler/murglar" ];
      startupWMClass = "com-badmanners-murglar-client-desktop-MainKt";
    })
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/java $out/bin

    unzip -p $src "composeResources/com.badmanners.murglar.client.desktop/drawable/app_icon.png" > app_icon.png
    install -Dm444 app_icon.png $out/share/icons/hicolor/512x512/apps/murglar.png
    install -Dm444 $src $out/share/java/murglar.jar

    makeWrapper ${jetbrains.jdk}/bin/java $out/bin/murglar \
      --suffix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          libGL # OpenGL runtime for Compose Desktop
          udev # libudev for JNA device access
        ]
      }" \
      --add-flags "-XX:TieredStopAtLevel=1 -Djna.library.path=${libvlc}/lib -jar $out/share/java/murglar.jar"

    runHook postInstall
  '';

  meta = lib.mkMeta {
    description = "Music streaming and downloader";
    homepage = "https://murglar.app";
    downloadPage = "https://github.com";
    changelog = "https://murglar.app";
    mainProgram = "murglar";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    license = lib.licenses.unfree;
  };
})
