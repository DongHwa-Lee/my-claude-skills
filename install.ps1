# Install every skill in .\skills into the Claude Code user skills folder (Windows).
# Usage: powershell -ExecutionPolicy Bypass -File .\install.ps1
#        (optional) $env:CLAUDE_SKILLS_DIR = 'D:\path'; before running
#        (optional) $env:SKIP_SKILLS = 'skill-creator other'   (space-separated names to skip)
$ErrorActionPreference = 'Stop'

$src  = Join-Path $PSScriptRoot 'skills'
$dest = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $HOME '.claude\skills' }
$skipList = @()
if ($env:SKIP_SKILLS) { $skipList = $env:SKIP_SKILLS -split '\s+' | Where-Object { $_ } }

function Write-Log([string]$msg) { Write-Host ("[{0}] {1}" -f (Get-Date -Format 'HH:mm:ss'), $msg) }

if (-not (Test-Path -LiteralPath $src -PathType Container)) {
    Write-Log "[ERROR] skills folder not found: $src"
    exit 1
}
New-Item -ItemType Directory -Force -Path $dest | Out-Null

$ok = 0; $fail = 0; $skip = 0
foreach ($dir in Get-ChildItem -LiteralPath $src -Directory) {
    $name = $dir.Name
    if ($skipList -contains $name) {
        Write-Log "[SKIP] $name (SKIP_SKILLS)"; $skip++; continue
    }
    if (-not (Test-Path -LiteralPath (Join-Path $dir.FullName 'SKILL.md'))) {
        Write-Log "[SKIP] $name (no SKILL.md)"; $skip++; continue
    }
    $target = Join-Path $dest $name
    try {
        if (Test-Path -LiteralPath $target) {
            $item = Get-Item -LiteralPath $target -Force
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                $item.Delete()   # symlink/junction: remove the link only, never the linked folder
            } else {
                Remove-Item -LiteralPath $target -Recurse -Force
            }
        }
        Copy-Item -LiteralPath $dir.FullName -Destination $target -Recurse -Force
        Write-Log "[OK]   $name"; $ok++
    } catch {
        Write-Log "[FAIL] $name : $($_.Exception.Message)"; $fail++
    }
}

Write-Log "Done: $ok installed, $fail failed, $skip skipped -> $dest"
if ($fail -gt 0) { exit 1 }
