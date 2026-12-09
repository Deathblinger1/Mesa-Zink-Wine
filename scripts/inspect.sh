#!/system/bin/sh
set -eu

ROOT="${1:-.}"
LIBDIR="$ROOT/lib"

if [ ! -d "$LIBDIR" ]; then
  echo "ERROR: expected library directory: $LIBDIR" >&2
  exit 2
fi

command -v file >/dev/null 2>&1 || {
  echo "file(1) is not installed; install it in Termux or inspect with llvm-readelf."
  exit 3
}

echo "== Shared libraries =="
find "$LIBDIR" -type f -name '*.so*' -print

echo
echo "== ELF architecture =="
find "$LIBDIR" -type f -name '*.so*' -exec file {} \\;

if command -v readelf >/dev/null 2>&1; then
  echo
  echo "== NEEDED entries =="
  find "$LIBDIR" -type f -name '*.so*' -exec sh -c '
    for f do
      echo "--- $f"
      readelf -d "$f" 2>/dev/null | grep NEEDED || true
    done
  ' sh {} +
fi

echo
echo "Inspection only. This script does not install or modify Winlator."
