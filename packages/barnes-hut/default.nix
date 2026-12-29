{
  lib,
  rustPlatform,
  fetchFromGitHub,
  makeWrapper,
  pkg-config,
  wayland,
  wayland-protocols,
  libxkbcommon,
  libX11,
  libXcursor,
  libXi,
  libXrandr,
  libxcb,
  vulkan-loader,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "barnes-hut";
  version = "0.1.0-unstable-2024-10-10";

  # master branch head: fixes the Linux EventLoopBuilder panic from upstream issue.
  src = fetchFromGitHub {
    owner = "DeadlockCode";
    repo = "barnes-hut";
    rev = "9c885beb22e1dce8023a21b494e056dccabec58e";
    hash = "sha256-rfhYDxWWRemxGcTy+naJR6ZMrk/JmlR/AwIOqLdwAfo=";
  };

  cargoLock = {
    lockFile = "${finalAttrs.src}/Cargo.lock";
    outputHashes = {
      "quarkstrom-0.1.0" = "sha256-mDnVc6ry0qPtrAgVkFrqqQanL8WGS76EBi5zqfsQu/Q=";
    };
  };

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];

  buildInputs = [
    wayland
    wayland-protocols
    libxkbcommon
    libX11
    libXcursor
    libXi
    libXrandr
    libxcb
    vulkan-loader
  ];

  # quarkstrom hardcodes wgpu Vulkan and winit dlopens libxkbcommon/libwayland;
  # expose both the loader paths and the NixOS ICD directory via the wrapper.
  postInstall = ''
    wrapProgram $out/bin/barnes-hut \
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          vulkan-loader
          libxkbcommon
          wayland
          libX11
          libXcursor
          libXi
          libXrandr
          libxcb
        ]
      }:/run/opengl-driver/lib" \
      --prefix XDG_DATA_DIRS : "/run/opengl-driver/share"
  '';

  doCheck = false; # simulation runs on GPU; no tests shipped upstream

  meta = {
    description = "Barnes-Hut N-body gravity simulation with a wgpu/Vulkan renderer";
    homepage = "https://github.com/DeadlockCode/barnes-hut";
    license = [
      lib.licenses.mit
      lib.licenses.asl20
    ];
    mainProgram = "barnes-hut";
    platforms = lib.platforms.linux;
    maintainers = [ ];
  };
})
