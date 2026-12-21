#!/bin/sh
# Packs mcpb/ into caretaky-mcp-<version>.mcpb and writes its SHA-256 into server.json.
# Usage: ./make-mcpb.sh   (from this folder)
set -e
cd "$(dirname "$0")"
version=$(python3 -c 'import json; print(json.load(open("mcpb/manifest.json"))["version"])')
out="caretaky-mcp-$version.mcpb"
rm -f "$out"
(cd mcpb && zip -q -X "../$out" manifest.json icon.png caretaky-mcp)
sum=$(shasum -a 256 "$out" | cut -d' ' -f1)
python3 - "$sum" "$version" <<'PY'
import json, sys
sum, version = sys.argv[1], sys.argv[2]
d = json.load(open("server.json"))
d["version"] = version
p = d["packages"][0]
p["fileSha256"] = sum
p["identifier"] = p["identifier"].rsplit("/download/", 1)[0] + f"/download/v{version}/caretaky-mcp-{version}.mcpb"
json.dump(d, open("server.json", "w"), indent=2)
open("server.json", "a").write("\n")
PY
echo "$out  $sum"
