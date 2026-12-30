{
  lib,
  fetchurl,
  runCommand,
  jq,
  buildNpmPackage,
  nodejs_26,
}:
let
  version = "1.6.0";

  tarball = fetchurl {
    url = "https://registry.npmjs.org/tuigram/-/tuigram-${version}.tgz";
    hash = "sha256-WCzzs+39VGrj4bEgs6uz2mhZU2BfICyC5ZKVr4jfp8U=";
  };

  # The published tarball carries no lockfile: the one beside this file was
  # generated (`npm install --package-lock-only`) after dropping devDependencies
  # and setting overrides.htmlparser2 = "^11.0.0". Override lifts domutils to
  # >=4.1.0 (no 3.x backport for the Dec 2026 DoS advisories) together with the
  # htmlparser2@11 domhandler 6 tree, avoiding mixed domhandler copies.
  src = runCommand "tuigram-src" { nativeBuildInputs = [ jq ]; } ''
    mkdir -p $out
    tar xzf ${tarball} -C $out --strip-components=1
    cp ${./package-lock.json} $out/package-lock.json
    jq 'del(.devDependencies) | .overrides.htmlparser2 = "^11.0.0"' "$out/package.json" > "$out/package.json.tmp"
    mv "$out/package.json.tmp" "$out/package.json"
  '';
in
buildNpmPackage {
  pname = "tuigram";
  inherit version src;

  # tuigram requires Node >= 26.4: the opentui renderer reaches its bundled Zig
  # library through node:ffi, which only that series exposes. The launcher
  # re-execs itself with --experimental-ffi, so the wrapper needs no extra
  # flags.
  nodejs = nodejs_26;

  # Published sources are runnable as-is; package.json has no build script.
  dontNpmBuild = true;

  # Hash of the production dependency tree only (devDependencies are removed by
  # `src`); from `prefetch-npm-deps package-lock.json`.
  npmDepsHash = "sha256-jNoWUF7ytDVmtu7PT7gFh4erBFn8nM0YEIPC3Zku/BA=";

  meta = {
    description = "Terminal UI client for Telegram";
    homepage = "https://github.com/leonid-shutov/tuigram";
    license = lib.licenses.mit;
    mainProgram = "tuigram";
    # @opentui/core installs a prebuilt native library for the host platform
    # (optionalDependency), so the dependency hash is pinned for x86_64-linux.
    platforms = [ "x86_64-linux" ];
    maintainers = [ ];
  };
}
