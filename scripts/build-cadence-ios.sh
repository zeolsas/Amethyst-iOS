#!/bin/bash
# Build the vendored Cadence 26.3 sources for an experimental iOS 26 IPA.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
src="$root/vendor/cadence"
out=${1:?output dylib path required}
mkdir -p "$(dirname "$out")"
xcrun --sdk iphoneos clang -target arm64-apple-ios26.0 -O2 -fno-objc-arc \
    -dynamiclib -install_name @rpath/libcadence.dylib \
    -framework UIKit -framework AVFAudio -framework CoreGraphics -framework CoreVideo \
    -framework Foundation -framework Metal -framework MetalFX -framework QuartzCore \
    -framework VideoToolbox -framework CoreMedia -framework AVFoundation -lz \
    "$src"/native/*.m "$src"/native/*.c -o "$out"
python3 - "$src" "$out" <<'PY'
import pathlib, re, subprocess, sys
src = pathlib.Path(sys.argv[1])
symbols = subprocess.check_output(['xcrun','nm','-gjU',sys.argv[2]],text=True).splitlines()
exports = {s[1:] for s in symbols if s.startswith('_mc_')}
required = set((src/'symbols.txt').read_text().splitlines())
if required - exports:
    sys.exit('Missing Cadence symbols: ' + str(sorted(required - exports)))
print(f'Cadence: {len(exports)} native exports, {len(required)} Java symbol references verified')
PY
