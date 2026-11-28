# Makes the "developer" commit that breaks the build, and pushes it.
# Usage, from the repository root:   ./demo/break.ps1            (pushes to main)
#                                     ./demo/break.ps1 -Branch x  (pushes to a new branch x)
param([string]$Branch = "")
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")
if ($Branch) { git switch -c $Branch }
Copy-Item -Recurse -Force (Join-Path $PSScriptRoot "break\*") .
git add README.md shop
git commit -q -F (Join-Path $PSScriptRoot "commit-message.txt")
if ($Branch) { git push -q -u origin $Branch } else { git push -q }
git log --oneline -1
