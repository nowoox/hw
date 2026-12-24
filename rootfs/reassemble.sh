#!/bin/sh
set -eu
cd "$(dirname "$0")"
for b in multica_server_local multica_web_local pgvector_pgvector_pg17; do
  cat "$b.rootfs.tar.part"* > "$b.rootfs.tar"
done
sha256sum -c SHA256SUMS 2>/dev/null | grep '\.rootfs\.tar:' || sha256sum *.rootfs.tar
