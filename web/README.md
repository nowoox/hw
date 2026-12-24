# multica-web Docker image (split archive)

Web UI Docker image of [multica-ai/multica](https://github.com/multica-ai/multica) (`main`, local build `multica-web:local`), built with `Dockerfile.web` (Next.js standalone), exported with `docker save` and split into parts under 100 MB for GitHub.

Companion server image parts are in the repository root (`multica-server.tar.part*`).

## Files

- `multica-web.tar.part01` (90 MiB)
- `multica-web.tar.part02` (90 MiB)
- `multica-web.tar.part03` (~80,25 MiB)
- `SHA256SUMS` — SHA-256 of the parts and of the reassembled tar

## Reassemble (PowerShell)

```powershell
$out = "multica-web.tar"
$fs = [System.IO.File]::OpenWrite($out)
try {
  Get-ChildItem "multica-web.tar.part*" | Sort-Object Name | ForEach-Object {
    $bytes = [System.IO.File]::ReadAllBytes($_.FullName)
    $fs.Write($bytes, 0, $bytes.Length)
  }
} finally { $fs.Close() }
```

## Verify and load

```powershell
Get-FileHash -Algorithm SHA256 multica-web.tar.part01, multica-web.tar.part02, multica-web.tar.part03, multica-web.tar
docker load -i multica-web.tar
docker run --rm -p 3000:3000 -e REMOTE_API_URL=http://backend:8080 multica-web:local
```

Default runtime env: `PORT=3000`, `HOSTNAME=0.0.0.0`, `REMOTE_API_URL=http://backend:8080`. For the full self-hosted stack see `SELF_HOSTING.md` and `docker-compose.selfhost.yml` in the upstream repository.
