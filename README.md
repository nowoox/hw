# pg_alpine rootfs (PostgreSQL 16.14 + pgvector 0.8.0 on Alpine/musl) — WSL1 usable base

Flat `docker export` rootfs tar for building Multica's PostgreSQL base on an
air-gapped Windows 10 x64 box via WSL1 (no VT-x, no Docker on the target).

This is the ONLY archive currently in the repo. The previously uploaded rootfs
parts for `multica_server_local` (Go backend), `multica_web_local` (Next.js web
UI) and `pgvector_pgvector_pg17` (Debian/glibc — not usable under WSL1) have
been removed from the tree; the receiving side already has them.

## File

- `rootfs/pg_alpine.rootfs.tar.part01..07` (<=90 MiB each) reassemble to
  `rootfs/pg_alpine.rootfs.tar` (594 012 160 bytes) with
  `rootfs/reassemble.ps1` / `rootfs/reassemble.sh`, verify against
  `rootfs/SHA256SUMS`. Full acceptance results and build recipe: `MANIFEST.txt`.

Unpack the rootfs tar inside a Linux filesystem (WSL1 `/...`), not on NTFS
(`C:\...`), otherwise symlinks are lost.
