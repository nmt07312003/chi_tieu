# Tải bản Node.js gọn nhẹ (bản LTS mới nhất, không cần cài đặt) từ nodejs.org
# vào thư mục ".node" của app. start.cmd gọi file này khi máy chưa có Node.js.
# File tải về được kiểm tra mã SHA-256 với danh sách chính thức của nodejs.org.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # tải nhanh hơn nhiều trên PowerShell 5
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$root = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $root '.node'
$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'x64' }

try {
  # Bản LTS mới nhất có gói zip cho Windows
  # PowerShell 5 trả cả mảng JSON thành MỘT đối tượng; "foreach" tách ra từng phiên bản
  $index = foreach ($item in (Invoke-RestMethod 'https://nodejs.org/dist/index.json')) { $item }
  $release = $index | Where-Object { $_.lts -and ($_.files -contains "win-$arch-zip") } | Select-Object -First 1
  if (-not $release) { throw 'Không tìm thấy bản Node.js phù hợp.' }
  $version = $release.version
  $name = "node-$version-win-$arch"
  $base = "https://nodejs.org/dist/$version"
  $zip = Join-Path $env:TEMP "$name.zip"

  Write-Host "   Đang tải $name.zip ..."
  Invoke-WebRequest "$base/$name.zip" -OutFile $zip -UseBasicParsing

  # Kiểm tra file không bị lỗi / bị sửa
  $sums = (Invoke-WebRequest "$base/SHASUMS256.txt" -UseBasicParsing).Content
  if ($sums -is [byte[]]) { $sums = [Text.Encoding]::ASCII.GetString($sums) }
  $line = ($sums -split "\r?\n") | Where-Object { $_ -match "\s$([regex]::Escape("$name.zip"))$" } | Select-Object -First 1
  $expected = ($line -split '\s+')[0]
  $actual = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
  if (-not $expected -or $expected -ne $actual) { throw 'Mã kiểm tra SHA-256 không khớp, đã hủy.' }
  Write-Host '   Đã kiểm tra file tải về (SHA-256 khớp).'

  Write-Host '   Đang giải nén...'
  $tmp = Join-Path $env:TEMP "thu-chi-node-$([guid]::NewGuid())"
  Expand-Archive $zip -DestinationPath $tmp -Force
  if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
  Move-Item (Join-Path $tmp $name) $dest
  Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
  Remove-Item $zip -Force -ErrorAction SilentlyContinue
  Write-Host "   Xong! Đã có Node.js $version trong thư mục .node"
} catch {
  Write-Host "   Lỗi khi tải Node.js: $($_.Exception.Message)"
  exit 1
}
