#!/bin/sh
# Run Velo 3D Town Defend on macOS.
#   ./run-mac.sh
#
# What it does (local only, no sudo, nothing is pushed anywhere):
#   1. Finds the Velo repo (default $HOME/velo, or $VELO_DIR if you set it).
#   2. Checks that `v` (V 0.5.2) is on your PATH.
#   3. Copies this towndefend folder into $VELO_DIR/examples/towndefend
#      with rsync (your files here stay untouched).
#   4. Copies the hero FBX from the upstream demo3d into the project
#      (the FBX is a binary and is not stored in this folder).
#   5. Runs `v run examples/towndefend` from the repo root.
# On failure it prints the error and suggests `v check examples/towndefend`.
set -e

# --- 1. find the Velo repo (its folder MUST be named `velo`) ---
VELO_DIR="${VELO_DIR:-$HOME/velo}"
if [ ! -d "$VELO_DIR" ]; then
	echo "Khong tim thay repo Velo o: $VELO_DIR"
	echo "Clone no truoc (nhanh 3d):"
	echo "  git clone --branch 3d https://github.com/velo-engine/velo.git ~/velo"
	exit 1
fi
if [ ! -d "$VELO_DIR/examples/demo3d" ]; then
	echo "Thu muc $VELO_DIR khong phai repo Velo (thieu examples/demo3d)."
	echo "Kiem tra lai VELO_DIR (mac dinh \$HOME/velo)."
	exit 1
fi

# --- 2. check V ---
if ! command -v v >/dev/null 2>&1; then
	echo "Khong tim thay lenh 'v' (ngon ngu V)."
	echo "Cai V 0.5.2 truoc, xem HUONG-DAN trong README.md:"
	echo "  brew install vlang        (neu da cai Homebrew)"
	echo "  # hoac tai v_macos_arm64.zip / v_macos_x86_64.zip tu"
	echo "  # https://github.com/vlang/v/releases/tag/0.5.2"
	exit 1
fi
echo "V: $(v version 2>/dev/null | head -n 1)"

# --- 3. sync this project into the Velo repo ---
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$VELO_DIR/examples/towndefend"
mkdir -p "$TARGET"
rsync -a --delete --exclude '.DS_Store' "$SCRIPT_DIR/" "$TARGET/"
echo "Da dong bo towndefend -> $TARGET"

# --- 4. hero FBX (binary, not stored in this folder) ---
FBX_SRC="$VELO_DIR/examples/demo3d/assets/models/than_dieu_run.fbx"
FBX_DST="$TARGET/assets/models/than_dieu_run.fbx"
if [ -f "$FBX_SRC" ]; then
	cp "$FBX_SRC" "$FBX_DST"
	echo "Da copy hero FBX tu demo3d."
else
	echo "THIEU FILE: $FBX_SRC"
	echo "Repo Velo goc phai co file nay (examples/demo3d/assets/models/)."
	echo "Kiem tra lai ban clone (git lfs? file bi thieu?)."
	exit 1
fi

# --- 5. run ---
cd "$VELO_DIR"
echo "Chay: v run examples/towndefend"
if ! v run examples/towndefend; then
	echo ""
	echo "Game dung lai voi loi o tren. Thu kiem tra kieu truoc:"
	echo "  cd $VELO_DIR && v -check examples/towndefend"
	exit 1
fi
