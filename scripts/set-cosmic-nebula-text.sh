#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SHADER_FILE="$REPO_DIR/shaders/cosmic_nebula.glsl"
BAKER_SCRIPT="$SCRIPT_DIR/bake-emblem-sdf.swift"
CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config.ghostty"

DEFAULT_FONT="ArialRoundedMTBold"

usage() {
  cat >&2 <<'EOF'
Usage:
  set-cosmic-nebula-text.sh <text> [--font <font-name-or-path | builtin>]
  set-cosmic-nebula-text.sh --list-fonts [filter]

Examples:
  ./scripts/set-cosmic-nebula-text.sh "YATTEIKI"
  ./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Futura-Bold"
  ./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Impact"
  ./scripts/set-cosmic-nebula-text.sh "やっていき" --font "HiraginoSans-W6"
  ./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "/path/to/CustomFont.ttf"
  ./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font builtin
  ./scripts/set-cosmic-nebula-text.sh --list-fonts Futura
EOF
}

if [[ $# -lt 1 ]]; then
  usage
  exit 1
fi

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
  usage
  exit 0
fi

if [[ "$1" == "--list-fonts" ]]; then
  shift
  exec swift "$BAKER_SCRIPT" --list "${1:-}"
fi

TEXT=""
FONT="$DEFAULT_FONT"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --font|-f)
      if [[ $# -lt 2 ]]; then
        echo "Error: --font requires a font name, file path, or 'builtin'." >&2
        exit 1
      fi
      FONT="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      if [[ -z "$TEXT" ]]; then
        TEXT="$1"
      else
        echo "Error: unexpected argument '$1'." >&2
        usage
        exit 1
      fi
      shift
      ;;
  esac
done

if [[ -z "$TEXT" ]]; then
  echo "Error: text argument is required." >&2
  usage
  exit 1
fi

if [[ ! -f "$SHADER_FILE" ]]; then
  echo "Error: shader file not found at $SHADER_FILE" >&2
  exit 1
fi

NEW_BLOCK_FILE="$(mktemp)"
trap 'rm -f "$NEW_BLOCK_FILE"' EXIT

if [[ "$FONT" == "builtin" ]]; then
  python3 - "$TEXT" > "$NEW_BLOCK_FILE" <<'PY'
import sys

text = sys.argv[1]
if len(text) == 0 or len(text) > 16:
    sys.stderr.write("Error: builtin font supports 1-16 ASCII characters.\n")
    sys.exit(1)

codes = []
for ch in text:
    code = ord(ch)
    if code < 32 or code > 126:
        sys.stderr.write(f"Error: unsupported character {ch!r} for builtin font (use a macOS font instead).\n")
        sys.exit(1)
    codes.append(code)

padded = codes + [0] * (16 - len(codes))
row1 = ", ".join(str(c) for c in padded[:8])
row2 = ", ".join(str(c) for c in padded[8:])
safe_comment = text.replace("*/", "").replace("\n", " ")

print("// BEGIN CN_TEXT_CONFIG (auto-managed by scripts/set-cosmic-nebula-text.sh)")
print(f'// Current text: "{safe_comment}" | font: "builtin"')
print("#define CN_USE_BAKED_SDF 0")
print(f"#define CN_TEXT_LEN      {len(codes)}")
print("const int CN_TEXT[16] = int[16](")
print(f"    {row1},")
print(f"    {row2}")
print(");")
print("// END CN_TEXT_CONFIG")
PY
else
  swift "$BAKER_SCRIPT" "$TEXT" "$FONT" > "$NEW_BLOCK_FILE"
fi

# Atomically splice the generated CN_TEXT_CONFIG block into shaders/cosmic_nebula.glsl
python3 - "$SHADER_FILE" "$NEW_BLOCK_FILE" <<'PY'
import sys, os, tempfile

shader_path = sys.argv[1]
block_path = sys.argv[2]

with open(shader_path, "r", encoding="utf-8") as f:
    src = f.read()

with open(block_path, "r", encoding="utf-8") as f:
    new_block = f.read().rstrip("\n")

start_marker = "// BEGIN CN_TEXT_CONFIG"
end_marker = "// END CN_TEXT_CONFIG"
s_idx = src.find(start_marker)
e_idx = src.find(end_marker)
if s_idx == -1 or e_idx == -1 or e_idx < s_idx:
    sys.stderr.write("Error: CN_TEXT_CONFIG block markers not found in shader.\n")
    sys.exit(1)

updated = src[:s_idx] + new_block + src[e_idx + len(end_marker):]

dir_name = os.path.dirname(shader_path)
fd, tmp_path = tempfile.mkstemp(prefix=".cosmic_nebula.", dir=dir_name)
try:
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.write(updated)
    os.replace(tmp_path, shader_path)
except Exception:
    os.unlink(tmp_path)
    raise
PY

echo "Updated $SHADER_FILE -> text=\"$TEXT\", font=\"$FONT\""

# Reload Ghostty if running and configured to use cosmic_nebula.glsl
if [[ -f "$CONFIG_FILE" ]]; then
  if grep -qE '^[[:space:]]*custom-shader[[:space:]]*=.*cosmic_nebula\.glsl' "$CONFIG_FILE"; then
    if pgrep -x ghostty >/dev/null 2>&1; then
      pkill -USR2 -x ghostty || true
      echo "Reloaded Ghostty (SIGUSR2)."
    fi
  else
    active_shader="$(grep -E '^[[:space:]]*custom-shader[[:space:]]*=' "$CONFIG_FILE" | tail -n 1 || true)"
    echo "Warning: $CONFIG_FILE is not set to cosmic_nebula.glsl (${active_shader:-no custom-shader set})." >&2
    echo "         Switch custom-shader to $SHADER_FILE and reload Ghostty (Cmd+Shift+,) to see the change." >&2
  fi
fi
