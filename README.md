# multica-server Docker image (split archive)

Server-side Docker image of [multica-ai/multica](https://github.com/multica-ai/multica) (`main`, local build `multica-server:local`), exported with `docker save` and split into parts under 100 MB for GitHub.

## Files

- `multica-server.tar.part01` (90 MiB)
- `multica-server.tar.part02` (~67,8 MiB)
- `SHA256SUMS` — SHA-256 of the parts and of the reassembled tar

## Reassemble (PowerShell)

```powershell
$out = "multica-server.tar"
$fs = [System.IO.File]::OpenWrite($out)
try {
  Get-ChildItem "multica-server.tar.part*" | Sort-Object Name | ForEach-Object {
    $bytes = [System.IO.File]::ReadAllBytes($_.FullName)
    $fs.Write($bytes, 0, $bytes.Length)
  }
} finally { $fs.Close() }
```

## Verify and load

```powershell
Get-FileHash -Algorithm SHA256 multica-server.tar.part01, multica-server.tar.part02, multica-server.tar
docker load -i multica-server.tar
docker run --rm -p 8080:8080 multica-server:local
```

The image contains the Go backend binaries from the repository's `Dockerfile`; running the full self-hosted stack also requires PostgreSQL 17 and environment variables (see `SELF_HOSTING.md` and `docker-compose.selfhost.yml` in the upstream repo).
