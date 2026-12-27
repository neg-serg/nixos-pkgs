{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  makeWrapper,
  nodejs,
}:

# Upstream is pure Node.js with zero runtime dependencies and no package-lock.json,
# so a wrapper around node avoids synthesising an npm lockfile for buildNpmPackage.
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "periodic-table-cli";
  version = "2.1.2";

  src = fetchFromGitHub {
    owner = "spirometaxas";
    repo = "periodic-table-cli";
    rev = "v${finalAttrs.version}";
    hash = "sha256-0b6JQWIH9BpfpeMDlsnxwsg1ai4xyCosmIphtYdTR5E=";
  };

  nativeBuildInputs = [ makeWrapper ];

  buildInputs = [ nodejs ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall

    appDir=$out/lib/node_modules/periodic-table-cli
    install -d "$appDir" $out/bin
    cp -r src package.json "$appDir"/
    install -Dm644 LICENSE $out/share/licenses/periodic-table-cli/LICENSE
    makeWrapper ${nodejs}/bin/node $out/bin/periodic-table-cli \
      --add-flags "$appDir/src/cli.js"

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    test "$($out/bin/periodic-table-cli --version | tr -d '[:space:]')" = "v${finalAttrs.version}(NodeJS)"
    $out/bin/periodic-table-cli --mode=chart --small > /dev/null
    $out/bin/periodic-table-cli --mode=data --symbol=Au > /dev/null

    runHook postInstallCheck
  '';

  meta = lib.mkMeta {
    description = "Interactive Periodic Table of Elements for the terminal";
    homepage = "https://github.com/spirometaxas/periodic-table-cli";
    license = lib.licenses.mit;
    mainProgram = "periodic-table-cli";
  };
})
