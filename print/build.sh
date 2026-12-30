#!/usr/bin/env bash
# Rebuild print/stl/*.stl and the Bambu Studio project from nanovna_fv2_case.scad
#   Plate 1  fit gauges and UHF panels (print first: they check the fit)
#   Plate 2  bezel
#   Plate 3  tray with handles
# Extra arguments go to OpenSCAD:  print/build.sh -D 'CALLSIGN="N0CALL"'
# Needs openscad, python3 and Bambu Studio (flatpak, started once).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
scad="$here/../nanovna_fv2_case.scad"
sysdir="${BBL_SYSTEM_DIR:-}"
for d in "$HOME/.config/BambuStudio/system/BBL" \
         "$HOME/.var/app/com.bambulab.BambuStudio/config/BambuStudio/system/BBL"; do
    [ -z "$sysdir" ] && [ -d "$d" ] && sysdir="$d"
done
[ -n "$sysdir" ] || { echo "Bambu Studio profiles not found; start Bambu Studio once" >&2; exit 1; }
# Inside the project: the flatpak cannot read the host's /tmp
work=$(mktemp -d "$here/.work.XXXXXX"); trap 'rm -rf "$work"' EXIT
if command -v bambu-studio >/dev/null; then bambu=(bambu-studio)
else bambu=(flatpak run --filesystem="$here" com.bambulab.BambuStudio); fi

echo "== STL export"
stl="$here/stl"; mkdir -p "$stl"
pids=()
for p in gauge_end gauge_front gauge_stylus uhf_panel_round uhf_panel_d bezel tray; do
    openscad -q -o "$stl/$p.stl" "$@" -D "PART=\"$p\"" "$scad" & pids+=($!)
done
for i in "${pids[@]}"; do wait "$i"; done

echo "== Presets"
flat() { python3 "$here/bambu/flatten_preset.py" "$1" "$sysdir" "$2"; }
flat "$sysdir/machine/Bambu Lab A1 0.4 nozzle.json" "$work/machine.json"
flat "$here/bambu/process.json" "$work/process.json"
flat "$sysdir/filament/Bambu PLA Basic @BBL A1.json" "$work/pla.json"

echo "== Project"
python3 - "$stl" > "$work/plates.json" <<'PY'
import json, sys
stl = sys.argv[1]
def part(p):
    d = {"path": f"{stl}/{p}.stl", "count": 1, "filaments": [1]}
    if p.startswith("uhf_panel"):       # solid: they carry the cable loads
        d["print_params"] = {"sparse_infill_density": "100%", "sparse_infill_pattern": "zig-zag"}
    return d
def plate(name, *parts):
    return {"plate_name": name, "need_arrange": True,
            "plate_params": {"curr_bed_type": "Textured PEI Plate"},
            "objects": [part(p) for p in parts]}
json.dump({"plates": [
    plate("1 Gauges and UHF panels - print first",
          "gauge_end", "gauge_front", "gauge_stylus", "uhf_panel_round", "uhf_panel_d"),
    plate("2 Bezel", "bezel"),
    plate("3 Tray", "tray"),
]}, sys.stdout)
PY
(cd "$work" && "${bambu[@]}" \
    --load-settings "$work/machine.json;$work/process.json" \
    --load-filaments "$work/pla.json" \
    --load-assemble-list "$work/plates.json" \
    --arrange 1 --export-3mf "$work/project.3mf")
python3 "$here/bambu/finish_project.py" "$work/project.3mf" "$here/bambu/process.json" \
    "#E8731A" "$here/nanovna_fv2_case_A1_PLA.3mf"
