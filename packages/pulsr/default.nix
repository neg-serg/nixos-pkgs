{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

# Terminal ridge visualiser for the computer's audio output
# (github:1337raspberry/pulsr). Linux capture speaks the PulseAudio native
# protocol to the default sink's monitor, so no libpulse build input is needed.
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "pulsr";
  version = "0.1.3";

  src = fetchFromGitHub {
    owner = "1337raspberry";
    repo = "pulsr";
    rev = "v${finalAttrs.version}";
    hash = "sha256-Qy70g0uMpfhwkosMfjcBGIyWLs73Id0W20UVI8/kN7k=";
  };

  cargoHash = "sha256-C9FLvPqY6G49q/rn7+O+GI4YVW+jwbPjwbeGMC+jM1Y=";

  meta = lib.mkMeta {
    description = "Ridge visualiser in the terminal for whatever the computer is playing";
    homepage = "https://github.com/1337raspberry/pulsr";
    license = lib.licenses.mit;
    mainProgram = "pulsr";
  };
})
