# Run from the directory containing rootfs\ (or pass -Root).
param([string]$Root = ".")
$ErrorActionPreference = "Stop"
foreach ($base in "multica_server_local", "multica_web_local", "pgvector_pgvector_pg17") {
    $out = Join-Path $Root "rootfs\$base.rootfs.tar"
    $fs = [System.IO.File]::OpenWrite($out)
    try {
        Get-ChildItem (Join-Path $Root "rootfs\$base.rootfs.tar.part*") | Sort-Object Name | ForEach-Object {
            $b = [System.IO.File]::ReadAllBytes($_.FullName)
            $fs.Write($b, 0, $b.Length)
        }
    } finally { $fs.Close() }
}
Push-Location (Join-Path $Root "rootfs")
try {
    Get-FileHash -Algorithm SHA256 *.rootfs.tar | Format-Table Hash, Path -AutoSize
} finally { Pop-Location }
