$ErrorActionPreference = "Stop"

$archive = "causal-tree-lab-source.zip"
$expected = "a49fda402df6cacbfb829bbb502277ea94bd69ea99000c7ea17b812e1cfef5b3"
$parts = Get-ChildItem "bundle/piece_*" | Sort-Object Name

$out = [System.IO.File]::Create($archive)
try {
    foreach ($part in $parts) {
        $bytes = [System.IO.File]::ReadAllBytes($part.FullName)
        $out.Write($bytes, 0, $bytes.Length)
    }
}
finally {
    $out.Close()
}

$actual = (Get-FileHash $archive -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actual -ne $expected) {
    throw "Checksum mismatch: expected $expected, got $actual"
}

Expand-Archive $archive -DestinationPath . -Force
Write-Host "Expanded the complete Causal Tree Lab source tree."
