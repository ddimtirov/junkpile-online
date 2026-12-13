param(
  [int]$Port = 4000,
  [string]$HostName = "127.0.0.1",
  [switch]$SkipInstall
)

$ErrorActionPreference = "Stop"

Remove-Item Env:BUNDLE_SYSTEM_BINDIR -ErrorAction SilentlyContinue

function Test-LocalCommand {
  param([string]$Name)
  $null -ne (Get-Command $Name -ErrorAction SilentlyContinue)
}

if (-not (Test-LocalCommand "ruby")) {
  $rubyBin = Get-ChildItem -Directory -Path "C:\Ruby*-x64\bin" -ErrorAction SilentlyContinue |
    Sort-Object FullName -Descending |
    Select-Object -First 1

  if ($rubyBin) {
    $env:Path = "$($rubyBin.FullName);$env:Path"
  } else {
    throw "Ruby is not installed or is not on PATH. Install Ruby+Devkit, then reopen PowerShell and rerun this script."
  }
}

if (-not (Test-LocalCommand "bundle")) {
  Write-Host "Bundler is not installed. Installing bundler..."
  gem install bundler
}

if (-not $SkipInstall) {
  bundle config set path vendor/bundle
  bundle install
}

bundle exec jekyll serve `
  --config _config.yml,_config.local.yml `
  --host $HostName `
  --port $Port `
  --livereload
