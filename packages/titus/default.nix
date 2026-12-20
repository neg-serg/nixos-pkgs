{
  lib,
  buildGoModule,
  fetchFromGitHub,
  git,
  pkg-config,
  vectorscan,
  writableTmpDirAsHomeHook,
}:

# Secrets scanner (github:praetorian-inc/titus) over source trees, git history
# and binary/archive files. Built with Vectorscan acceleration, which is
# upstream's default via the `vectorscan` Go tag; the pure-Go engine remains
# available if the C library is absent at build time.
buildGoModule (finalAttrs: {
  pname = "titus";
  version = "1.3.1";

  src = fetchFromGitHub {
    owner = "praetorian-inc";
    repo = "titus";
    rev = "v${finalAttrs.version}";
    hash = "sha256-FwGTjXq5VGBCdOOuY4GQK/IC348zSzrVf/LyM60IgK0=";
  };

  vendorHash = "sha256-CSJSOjBR6cZf2/ZczkFZDO8v3mO4AMArRasJLTt1yTM=";

  subPackages = [ "cmd/titus" ];

  tags = [ "vectorscan" ];

  nativeBuildInputs = [
    pkg-config
    writableTmpDirAsHomeHook
  ];
  nativeCheckInputs = [ git ];
  buildInputs = [ vectorscan ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
  ];

  meta = lib.mkMeta {
    description = "High-performance secrets scanner for source code, git history and binary files";
    homepage = "https://github.com/praetorian-inc/titus";
    license = lib.licenses.asl20;
    mainProgram = "titus";
  };
})
