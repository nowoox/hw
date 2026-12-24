# Multica offline rootfs bundle (air-gapped Windows / WSL1)

Flat `docker export` rootfs tars (NOT `docker save`) for Multica self-hosting without Docker/VMs:

- `rootfs/multica_server_local.rootfs.tar` — Go backend (`/app/server` static, `/app/migrate`, `/app/migrations`)
- `rootfs/multica_web_local.rootfs.tar` — Next.js standalone web UI + Node 22
- `rootfs/pgvector_pgvector_pg17.rootfs.tar` — PostgreSQL 17 + pgvector 1.0.0

Parts are split into <=90 MiB chunks for GitHub; reassemble with `rootfs/reassemble.ps1`
(or `rootfs/reassemble.sh`) and verify with `rootfs/SHA256SUMS`. Full details and
acceptance-check results: [`MANIFEST.txt`](MANIFEST.txt).

Important: unpack the rootfs tars inside a Linux filesystem (WSL1 `/...`), not on NTFS
(`C:\...`), otherwise symlinks are lost.
