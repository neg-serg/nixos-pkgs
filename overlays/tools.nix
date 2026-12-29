inputs: _final: prev:
let
  packagesRoot = ../packages;
  callPkg =
    path: extraArgs:
    let
      f = import path;
      wantsInputs = builtins.hasAttr "inputs" (builtins.functionArgs f);
      autoArgs = if wantsInputs then { inherit inputs; } else { };
    in
    prev.callPackage path (autoArgs // extraArgs);
in
{

  neg = (prev.neg or { }) // rec {
    # Surfingkeys configuration
    surfingkeys_conf = callPkg (packagesRoot + "/surfingkeys-conf") { };
    "surfingkeys-conf" = surfingkeys_conf;

    rsmetrx = inputs.rsmetrx.packages.${prev.stdenv.hostPlatform.system}.default;

    # A terminal UI for SQL databases
    sqlit = callPkg (packagesRoot + "/sqlit") { };

    # Music album metadata CLI (used by music-rename script)
    albumdetails = callPkg (packagesRoot + "/albumdetails") { };

    # Better Shell History - Git-aware predictive terminal history tool

    # Trader Workstation (IBKR) packaged from upstream installer

    # duf fork with --style plain, --no-header, --no-bars flags
    duf = callPkg (packagesRoot + "/duf") { };

    # Local AI proxy for Claude Code / OpenCode
    proxypilot = callPkg (packagesRoot + "/proxypilot") { };

    # Terminal protein structure viewer — interactive 3D visualization of PDB/mmCIF
    proteinview = callPkg (packagesRoot + "/proteinview") { };

    # AI agent tool for code assistance
    sidecar = callPkg (packagesRoot + "/sidecar") { };

    # Native Rust-based zsh syntax highlighting engine
    zsh-native-syntax = callPkg (packagesRoot + "/zsh-native-syntax") { };

    # Random solar system simulator for the terminal
    solarust = callPkg (packagesRoot + "/solarust") { };

    # Image/GIF/video recolor tool with custom palettes
    palettum = callPkg (packagesRoot + "/palettum") { };

    # Run GUI windows inside your terminal (Wayland compositor → ANSI)
    termeverything = callPkg (packagesRoot + "/termeverything") { };

    # Animated ASCII art GIF renderer alongside sysinfo output
    brrtfetch = callPkg (packagesRoot + "/brrtfetch") { };

    # Push-to-talk voice typing tool (F9 to record, transcribe, paste)
    talktype = callPkg (packagesRoot + "/talktype") { };

    # Nmap front-end (31 modules, 459 scan profiles), patched for XDG state
    sandmap = callPkg (packagesRoot + "/sandmap") { };

    # Secrets scanner for source code, git history and binaries
    titus = callPkg (packagesRoot + "/titus") { };

    # Terminal ridge visualiser for the computer's audio output
    pulsr = callPkg (packagesRoot + "/pulsr") { };

    # C23/C++23 compiler with its own runtime and standard library
    ftlc = callPkg (packagesRoot + "/ftlc") { };

    # Interactive Periodic Table of Elements for the terminal
    periodic-table-cli = callPkg (packagesRoot + "/periodic-table-cli") { };

    # Browser agent and CDP automation CLI (on-demand via nix-apps)
    browser-use = callPkg (packagesRoot + "/browser-use") { };

    # Barnes-Hut N-body gravity simulation (wgpu/Vulkan GUI, on-demand)
    barnes-hut = callPkg (packagesRoot + "/barnes-hut") { };
  };
}
