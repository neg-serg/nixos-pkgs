{
  lib,
  stdenv,
  fetchFromGitHub,
  diffutils,
  glibc,
}:

# FTLC C23/C++23 compiler (github:rysana-os/ftlc). Bootstraps from stdenv g++
# (GCC >= 14) and self-hosts stage1 -> stage2 -> stage3 exactly as upstream's
# release workflow, verifying stage2 against checksums.txt.
stdenv.mkDerivation (finalAttrs: {
  pname = "ftlc";
  version = "0.4.28";

  src = fetchFromGitHub {
    owner = "rysana-os";
    repo = "ftlc";
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-QWNNZONNnSjKqysmtKV+iTC65a0H0Jh32XQhNHmAfZE=";
  };

  # Only stage0 (built by g++) links system glibc statically; keep glibc.static out
  # of global NIX_LDFLAGS so dynamic mkembed/mkimage do not pull libc.a pieces.
  nativeBuildInputs = [ diffutils ];

  # Keep $out/bin/ftlc byte-identical to the verified upstream release binary.
  dontStrip = true;
  dontPatchELF = true;

  buildPhase = ''
    runHook preBuild

    flags="-std=c++23 -O3 -Wall -Wextra -Wno-unused-parameter"
    mkdir -p build/gen

    g++ -std=c++23 -O2 src/tools/mkembed.cpp -o build/mkembed
    build/mkembed src build/gen
    g++ -std=c++23 -O1 -Isrc -Ibuild/gen src/tools/mkimage.cpp -o build/mkimage
    build/mkimage build/gen/libimage.bin build/gen/libimage_embed.cpp

    g++ -std=c++23 -O0 -w -Isrc -Ibuild/gen src/unity.cpp -static -L${glibc.static}/lib -o build/stage0
    build/stage0 $flags -Isrc -Ibuild/gen src/unity.cpp -static -o build/stage1

    rm -rf build/rtmemo && mkdir -p build/rtmemo
    n=0
    for f in src/tools/train/*.c src/tools/train/*.cpp; do
      for o in -O0 -O3; do
        n=$((n + 1))
        mkdir -p "build/rtmemo/$n"
        (cd build/rtmemo && FTLC_RTMEMO_RECORD="$PWD/$n" FTLC_NOCACHE=1 ../stage1 $o "../../$f" -o /dev/null)
      done
    done
    build/mkembed --rtmemo build/rtmemo build/gen
    memo="-DFTLC_RTMEMO_IMAGE=$(sha256sum build/gen/rtmemo.inc | cut -c1-64)"

    build/stage1 $flags $memo -Isrc -Ibuild/gen src/unity.cpp -static -o build/stage2
    build/stage2 $flags $memo -Isrc -Ibuild/gen src/unity.cpp -static -o build/stage3
    cmp build/stage2 build/stage3

    runHook postBuild
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck

    expected=$(awk '$2 == "ftlc-x64-linux" { print $1 }' checksums.txt)
    test -n "$expected"
    echo "$expected  build/stage2" | sha256sum -c -

    version_out=$(./build/stage2 --version)
    case "$version_out" in
      "ftlc ${finalAttrs.version} "*) ;;
      *) echo "unexpected --version output: $version_out" >&2; exit 1 ;;
    esac

    mkdir -p check
    printf '%s\n' '#include <stdio.h>' 'int main(void) { return puts("c-ok") < 0; }' > check/hello.c
    printf '%s\n' '#include <string>' '#include <cstdio>' 'int main() { std::string s = "cpp-ok"; std::puts(s.c_str()); }' > check/hello.cpp
    ./build/stage2 check/hello.c -o check/hello-c
    test "$(check/hello-c)" = "c-ok"
    ./build/stage2 check/hello.cpp -o check/hello-cpp
    test "$(check/hello-cpp)" = "cpp-ok"

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    install -Dm755 build/stage2 $out/bin/ftlc
    install -Dm644 LICENSE $out/share/licenses/ftlc/LICENSE
    install -Dm644 docs/apache-2.0.txt $out/share/licenses/ftlc/apache-2.0.txt

    runHook postInstall
  '';

  meta = lib.mkMeta {
    description = "Fast C23 and C++23 compiler with its own runtime and standard library";
    homepage = "https://rysana.com/ftlc";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "ftlc";
  };
})
