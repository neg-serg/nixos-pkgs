{
  lib,
  rustPlatform,
  fetchFromGitHub,
  cmake,
  installShellFiles,
  pkg-config,
  git,
  bzip2,
  bzip3,
  xz,
  zlib,
  zstd,
}:
# 0.8.1 ignores invalid Unix permissions and setuid bits from zip archives
# (upstream PR #1007). Build a full recipe instead of overriding nixpkgs' 0.8.0:
# overrideAttrs would retain the old cargoDeps/vendor-staging hash under the new
# Rust platform flow and fail the fixed-output fetch.
rustPlatform.buildRustPackage rec {
  pname = "ouch";
  version = "0.8.1";
  src = fetchFromGitHub {
    owner = "ouch-org";
    repo = "ouch";
    rev = version;
    hash = "sha256-fxBalMi5xdLNBnd5VIdAYDIjbSBrOPrmpKlKW1DmbxQ=";
  };
  cargoHash = "sha256-kYef8Xsi1gO0V2yXHiTkPi2rFjECw3jjhADSMhhu5zg=";

  # 0.8.1 sanitizes the archive mode but still creates files with the
  # (garbage) mode: for bandcamp zips (mode 0o4032, no S_IFMT) that yields
  # 0o032 -> umask -> 0o010 and extraction fails with EACCES. Backport the
  # upstream main fix (valid_unix_permissions): fall back to 0o644 when the
  # zip mode carries no Unix file-type bits.
  patches = [ ./ouch-valid-unix-perms.patch ];
  nativeBuildInputs = [
    cmake
    installShellFiles
    pkg-config
    rustPlatform.bindgenHook
  ];
  nativeCheckInputs = [ git ];
  buildInputs = [
    bzip2
    bzip3
    xz
    zlib
    zstd
  ];
  buildNoDefaultFeatures = true;
  buildFeatures = [
    "use_zlib"
    "use_zstd_thin"
    "bzip3"
    "zstd/pkg-config"
  ];
  postInstall = ''
    installManPage artifacts/*.1
    installShellCompletion artifacts/ouch.{bash,fish} --zsh artifacts/_ouch --nushell artifacts/ouch.nu
  '';
  env.OUCH_ARTIFACTS_FOLDER = "artifacts";
  meta = {
    description = "Command-line utility for easily compressing and decompressing files and directories";
    homepage = "https://github.com/ouch-org/ouch";
    changelog = "https://github.com/ouch-org/ouch/blob/${version}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      psibi
      krovuxdev
      philocalyst
    ];
    platforms = lib.platforms.all;
    mainProgram = "ouch";
  };
}
