param(
  [int]$Port = 8000
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Serving Donut Studio at http://127.0.0.1:$Port"
Write-Host "Press Ctrl+C to stop."
python -m http.server $Port --bind 127.0.0.1 --directory "$root"
