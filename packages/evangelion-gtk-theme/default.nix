{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation rec {
  pname = "evangelion-gtk-theme";
  version = "unstable-2026-12-15";

  # Upstream: amber-on-black GTK 3/4, GNOME Shell, Cinnamon and Metacity theme
  # plus a matching icon theme (github:daedalus/Evangelion-GTK). The optional
  # fonts are not downloaded; the stylesheets fall back to system fonts.
  src = fetchFromGitHub {
    owner = "daedalus";
    repo = "Evangelion-GTK";
    rev = "1d1c6086705d167a0913d23bf793a1beae33a3a3";
    hash = "sha256-SqStIXdUtE5P/urlV/R2mj8427bF6KTrsQdzQfnO25c=";
  };

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share/themes" "$out/share/icons"
    cp -r Evangelion "$out/share/themes/"
    cp -r icons/Evangelion "$out/share/icons/"
    install -Dm644 LICENSE "$out/share/doc/${pname}/LICENSE"
    runHook postInstall
  '';

  meta = with lib; {
    description = "Evangelion amber-on-black GTK 3/4, GNOME Shell, Cinnamon and Metacity theme with a matching icon theme";
    homepage = "https://github.com/daedalus/Evangelion-GTK";
    # Only _base.css is generated from GTK's Adwaita and stays LGPL-2.1-or-later.
    license = [
      licenses.mit
      licenses.lgpl21Plus
    ];
    platforms = platforms.linux;
  };
}
