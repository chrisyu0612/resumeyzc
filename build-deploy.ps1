$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$outDir = Join-Path $root 'deploy-ready'
$utf8NoBom = New-Object System.Text.UTF8Encoding $false

function Write-Utf8NoBom($path, $content) {
    [System.IO.File]::WriteAllText($path, $content, $utf8NoBom)
}

if (Test-Path $outDir) { Remove-Item $outDir -Recurse -Force }
New-Item -ItemType Directory -Path $outDir | Out-Null
New-Item -ItemType Directory -Path (Join-Path $outDir 'css') | Out-Null
New-Item -ItemType Directory -Path (Join-Path $outDir 'js') | Out-Null

$html = Get-Content (Join-Path $root 'index.html') -Raw -Encoding UTF8
$css = Get-Content (Join-Path $root 'css\style.css') -Raw -Encoding UTF8
$js = Get-Content (Join-Path $root 'js\main.js') -Raw -Encoding UTF8

Write-Utf8NoBom (Join-Path $outDir 'index.html') $html
Write-Utf8NoBom (Join-Path $outDir 'css\style.css') $css
Write-Utf8NoBom (Join-Path $outDir 'js\main.js') $js
Copy-Item (Join-Path $root 'assets') $outDir -Recurse

$fileCount = (Get-ChildItem $outDir -Recurse -File).Count
Write-Host "deploy-ready built: $fileCount files (no BOM)"
Write-Host "  index.html + css/ + js/ + assets/"
