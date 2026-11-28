# reel-studio setup for Windows. Run in PowerShell:  powershell -ExecutionPolicy Bypass -File scripts\setup.ps1
# Safe to re-run: it only installs what is missing.
$ErrorActionPreference = "Continue"
$root = Split-Path -Parent $PSScriptRoot

function Have($cmd) { $null -ne (Get-Command $cmd -ErrorAction SilentlyContinue) }
function WingetInstall($id, $check) {
  if (Have $check) { Write-Host "[ok]      $check already installed" -ForegroundColor Green; return }
  Write-Host "[install] $id" -ForegroundColor Yellow
  winget install -e --id $id --accept-package-agreements --accept-source-agreements
}
function PipInstall($pkg, $check) {
  if (Have $check) { Write-Host "[ok]      $check already installed" -ForegroundColor Green; return }
  Write-Host "[install] pip $pkg" -ForegroundColor Yellow
  python -m pip install --upgrade $pkg
}

Write-Host "`n== 1. Base tools (winget) ==" -ForegroundColor Cyan
WingetInstall "Git.Git" "git"
WingetInstall "OpenJS.NodeJS.LTS" "node"
WingetInstall "Python.Python.3.12" "python"
WingetInstall "Gyan.FFmpeg" "ffmpeg"
WingetInstall "yt-dlp.yt-dlp" "yt-dlp"

Write-Host "`n!! If Git/Node/Python/FFmpeg were just installed, CLOSE this window, open a new PowerShell and re-run this script so PATH refreshes.`n" -ForegroundColor Magenta

Write-Host "== 2. Python tools ==" -ForegroundColor Cyan
if (Have "python") {
  PipInstall "openai-whisper" "whisper"
  PipInstall "rembg[cli]" "rembg"
  PipInstall "manim" "manim"
}

Write-Host "`n== 3. Claude Code ==" -ForegroundColor Cyan
if (Have "claude") { Write-Host "[ok]      claude already installed" -ForegroundColor Green }
elseif (Have "npm") { npm install -g @anthropic-ai/claude-code }

Write-Host "`n== 4. Reference repos into vendor/ ==" -ForegroundColor Cyan
$repos = @(
  "anthropics/skills",
  "heygen-com/hyperframes",
  "mrdoob/three.js",
  "ManimCommunity/manim",
  "adithya-s-k/manim_skill",
  "alexgreensh/anidoodle",
  "alchaincyf/huashu-art-motion",
  "acamposuribe/p5.brush",
  "LottieFiles/motion-design-skill"
)
if (Have "git") {
  foreach ($r in $repos) {
    $name = $r.Split("/")[1]
    $dest = Join-Path $root "vendor\$name"
    if (Test-Path $dest) { Write-Host "[ok]      vendor\$name exists" -ForegroundColor Green }
    else { git clone --depth 1 "https://github.com/$r.git" $dest }
  }
}

Write-Host "`n== 5. Final check ==" -ForegroundColor Cyan
foreach ($t in "git","node","npm","python","ffmpeg","yt-dlp","whisper","rembg","manim","claude") {
  if (Have $t) { Write-Host ("  OK       " + $t) -ForegroundColor Green } else { Write-Host ("  MISSING  " + $t) -ForegroundColor Red }
}
Write-Host "`nWeb/paid tools (no install): ElevenLabs, ChatGPT images, SuperProfile/ManyChat. Log in and note it in README.md." -ForegroundColor Cyan
