# Publish the built APKs as a GitHub Release tagged v<version in pubspec.yaml>.
#   pwsh -File pipeline/release.ps1 -Check   only make sure this version has no release yet (run before the long build)
#   pwsh -File pipeline/release.ps1          create the release with both APKs
param([switch]$Check)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$repo = 'rajkumar82/PaperScanner'

if ((Get-Content pubspec.yaml -Raw) -notmatch '(?m)^version:\s*([0-9]+\.[0-9]+\.[0-9]+)') { throw 'No version found in pubspec.yaml.' }
$version = $Matches[1]
$tag = "v$version"

$tags = gh release list --repo $repo --limit 200 --json tagName --jq '.[].tagName'
if ($LASTEXITCODE -ne 0) { throw 'gh could not list the releases. Check "gh auth status".' }
if ($tags -contains $tag) { throw "Release $tag already exists. Raise the version in pubspec.yaml, commit, push and build again." }
if ($Check) { Write-Host "$tag is not released yet."; return }

$apks = 'build/app/outputs/flutter-apk/paperscanner.apk', 'build/app/outputs/flutter-apk/paperscanner-armv7.apk'
$commit = git rev-parse HEAD
gh release create $tag @apks --repo $repo --target $commit --title "PaperScanner $tag" --generate-notes
if ($LASTEXITCODE -ne 0) { throw "gh could not create release $tag." }
