#!/usr/bin/env python3
"""Writes the CycloneDX SBOM of a release that repackages a GetStream/webrtc binary.

GetStream/webrtc publishes an SBOM of each binary it releases, with the
binary's SHA-256 on its root component. This checks that hash against the
upstream file, then writes an SBOM whose root is this repository's package,
which depends on the upstream WebRTC build and, through it, on everything
that build links.

  sbom.py --upstream webrtc-apple.cdx.json --upstream-file WebRTC.xcframework.zip \
      --upstream-url https://github.com/GetStream/webrtc/releases/download/<tag>/webrtc-apple.cdx.json \
      --name StreamWebRTC --version 156.0.7 --purl pkg:swift/... \
      --file StreamWebRTC.xcframework.zip [--file ...] --output out.cdx.json
"""

import argparse
import datetime
import hashlib
import json
import os
import sys
import uuid

SUPPLIER = {"name": "Stream.io Inc", "url": ["https://getstream.io"]}


def sha256(path):
    digest = hashlib.sha256()
    with open(path, "rb") as binary:
        for chunk in iter(lambda: binary.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--upstream", required=True, help="the GetStream/webrtc SBOM")
    parser.add_argument("--upstream-file", required=True, help="the GetStream/webrtc file it describes")
    parser.add_argument("--upstream-url", required=True, help="where the GetStream/webrtc SBOM is published")
    parser.add_argument("--name", required=True)
    parser.add_argument("--version", required=True)
    parser.add_argument("--purl", required=True)
    parser.add_argument("--repository", required=True, help="URL of this repository")
    parser.add_argument("--file", action="append", required=True,
                        help="a release file; the first is the package, the others are listed with their hashes")
    parser.add_argument("--output", required=True)
    args = parser.parse_args()

    with open(args.upstream, encoding="utf-8") as upstream_file:
        upstream = json.load(upstream_file)
    webrtc = upstream["metadata"]["component"]
    recorded = {item["alg"]: item["content"] for item in webrtc.get("hashes", [])}.get("SHA-256")
    actual = sha256(args.upstream_file)
    if recorded != actual:
        sys.exit(f"sbom: {args.upstream_file} has SHA-256 {actual}, but the upstream SBOM describes {recorded}")

    webrtc = dict(webrtc)
    webrtc["externalReferences"] = list(webrtc.get("externalReferences", [])) + [
        {"type": "bom", "url": args.upstream_url},
    ]
    files = [
        {
            "type": "file",
            "bom-ref": f"file:{os.path.basename(path)}",
            "name": os.path.basename(path),
            "hashes": [{"alg": "SHA-256", "content": sha256(path)}],
        }
        for path in args.file[1:]
    ]
    root_ref = args.name
    root = {
        "type": "library",
        "bom-ref": root_ref,
        "supplier": SUPPLIER,
        "name": args.name,
        "version": args.version,
        "purl": args.purl,
        "hashes": [{"alg": "SHA-256", "content": sha256(args.file[0])}],
        "externalReferences": [{"type": "vcs", "url": args.repository}],
        "properties": [{"name": "io.getstream.webrtc:file", "value": os.path.basename(args.file[0])}],
    }
    bom = {
        "bomFormat": "CycloneDX",
        "specVersion": "1.6",
        "serialNumber": f"urn:uuid:{uuid.uuid4()}",
        "version": 1,
        "metadata": {
            "timestamp": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
            "lifecycles": [{"phase": "post-build"}],
            "tools": {"components": [{
                "type": "application",
                "name": ".github/scripts/sbom.py",
                "externalReferences": [{"type": "vcs", "url": args.repository}],
            }]},
            "component": root,
            "supplier": SUPPLIER,
        },
        "components": [webrtc] + files + upstream.get("components", []),
        "dependencies": [{"ref": root_ref, "dependsOn": [webrtc["bom-ref"]]}]
        + [{"ref": item["bom-ref"], "dependsOn": [webrtc["bom-ref"]]} for item in files]
        + upstream.get("dependencies", []),
    }
    with open(args.output, "w", encoding="utf-8") as out:
        json.dump(bom, out, indent=2, ensure_ascii=False)
        out.write("\n")
    print(f"sbom: wrote {args.output}: {len(bom['components'])} components", file=sys.stderr)


if __name__ == "__main__":
    main()
