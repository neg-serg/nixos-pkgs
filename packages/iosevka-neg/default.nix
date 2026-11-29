{
  lib,
  iosevka,
  nerd-font-patcher,
  runCommand,
}:
let
  buildPlan = builtins.readFile ./iosevka-neg.toml;

  mkPlain =
    set:
    iosevka.override {
      inherit set;
      privateBuildPlan = buildPlan;
    };

  # `--mono`/`-s` tells the patcher to treat the source as monospaced: it
  # refuses (exit 1, no output) on the quasi and proportional plans, so the
  # width flag follows the set. Collect job statuses explicitly because a bare
  # `wait` returns 0 even when every patcher failed, which used to ship an
  # empty font directory silently.
  mkNerd =
    widthFlags: plain:
    runCommand "iosevka-nerd-font-${plain.version}"
      {
        buildInputs = [ nerd-font-patcher ];
      }
      ''
        set -euo pipefail
        outDir="$out/share/fonts/truetype"

        mkdir -p "$outDir"

        pids=()
        for fontfile in ${plain}/share/fonts/truetype/*; do
          nerd-font-patcher "$fontfile" \
            --complete ${lib.escapeShellArgs widthFlags} --makegroups '-1' --careful \
            --outputdir "$outDir" &
          pids+=("$!")
        done
        for pid in "''${pids[@]}"; do
          wait "$pid"
        done
      '';

  plainMono = mkPlain "";
  plainQuasi = mkPlain "quasi";
  plainProp = mkPlain "prop";
in
{
  normal = plainMono;
  quasi = plainQuasi;
  prop = plainProp;
  nerd-font = mkNerd [ "-s" ] plainMono;
  nerd-font-quasi = mkNerd [ "--single-width-glyphs" ] plainQuasi;
  nerd-font-prop = mkNerd [ "--variable-width-glyphs" ] plainProp;
}
