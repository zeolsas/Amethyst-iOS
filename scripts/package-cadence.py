"""Prepare a private renderer-only Fabric mod from Cadence 1.1.0-beta.6."""
import json
import sys
from pathlib import Path
import zipfile

with zipfile.ZipFile(sys.argv[1]) as source:
    meta = json.loads(source.read("fabric.mod.json"))
    if (meta["id"], meta["version"]) != ("cadence", "1.1.0-beta.6"):
        sys.exit("Expected Cadence 1.1.0-beta.6")
    # Use identical iOS symbols for the extracted copy and the signed
    # framework. The launcher checks even private symbols before redirecting.

    meta.pop("jars", None)
    with zipfile.ZipFile(sys.argv[2], "w") as dest:
        for item in source.infolist():
            if item.filename.startswith(("META-INF/jars/", "natives/CadenceHelper.app/")):
                continue
            data = source.read(item)
            if item.filename == "fabric.mod.json":
                data = json.dumps(meta).encode()
            dest.writestr(item, data)
        dest.writestr("natives/libmcmetal.dylib", Path(sys.argv[3]).read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
