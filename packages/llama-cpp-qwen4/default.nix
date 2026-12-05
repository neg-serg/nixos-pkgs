{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  pkg-config,
  shaderc,
  spirv-headers,
  vulkan-headers,
  vulkan-loader,
  openssl,
}:

# llama.cpp at the first master commit that carries both the Qwen4
# architecture (#33626, merged 2026-12-03) and the RDNA4 Flash Attention
# tuning (#33683, merged 2026-12-04).
#
# nixpkgs still packages llama-cpp 1.0.0, which predates the architecture, so
# a Qwen4 GGUF is rejected at load time ("unknown model architecture"). This is
# a second Vulkan binary beside the stable `llama-cpp-vulkan`, the same pattern
# as `llama-cpp-inkling`: only the Qwen4 tiers point at it, so a master-only
# regression cannot reach the rest of the fleet. Delete it once nixpkgs ships a
# llama-cpp at or after #33626.
stdenv.mkDerivation {
  pname = "llama-cpp-qwen4";
  version = "1.1.1-230c2d5d";

  src = fetchFromGitHub {
    owner = "ggml-org";
    repo = "llama.cpp";
    rev = "230c2d5d65d04fcd95dcc2f8b389a2cdd60b137d";
    hash = "sha256-RSTpZHq7hfq3/qntBiN7bwTgSrFANkVqU4I4jJluZ3E=";
  };

  # Upstream builds the server's web UI with npm from `tools/ui`. Nothing here
  # reads the UI: llama-swap speaks the OpenAI API.
  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    shaderc # glslc compiles the Vulkan shaders at build time
  ];

  buildInputs = [
    openssl
    spirv-headers
    vulkan-headers
    vulkan-loader
  ];

  cmakeFlags = [
    (lib.cmakeBool "GGML_NATIVE" false) # -march=native would bind the binary to this CPU
    (lib.cmakeBool "GGML_VULKAN" true)
    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
    (lib.cmakeBool "LLAMA_BUILD_SERVER" true)
    (lib.cmakeBool "LLAMA_BUILD_TOOLS" true) # llama-bench, mtmd
    (lib.cmakeBool "LLAMA_BUILD_EXAMPLES" false)
    (lib.cmakeBool "LLAMA_BUILD_TESTS" false)
    (lib.cmakeBool "LLAMA_BUILD_HTML" false)
    (lib.cmakeBool "LLAMA_BUILD_IS_DEV" false)
    (lib.cmakeBool "LLAMA_OPENSSL" true)
    (lib.cmakeFeature "LLAMA_BUILD_NUMBER" "33778")
    (lib.cmakeFeature "LLAMA_BUILD_COMMIT" "230c2d5d")
  ];

  enableParallelBuilding = true;
  doCheck = false;

  meta = {
    description = "llama.cpp with the Qwen4 architecture (Vulkan)";
    homepage = "https://github.com/ggml-org/llama.cpp/pull/33626";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    maintainers = [ ];
    mainProgram = "llama-server";
  };
}
