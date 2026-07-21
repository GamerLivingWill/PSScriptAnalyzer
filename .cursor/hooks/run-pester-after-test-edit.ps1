# Runs targeted Pester when a rule test file is edited.
# Receives hook JSON on stdin; returns JSON on stdout.

$ErrorActionPreference = 'Stop'

$stdin = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($stdin)) {
    Write-Output '{}'
    exit 0
}

try {
    $input = $stdin | ConvertFrom-Json
}
catch {
    Write-Output '{}'
    exit 0
}

$filePath = $input.file_path
if (-not $filePath) { $filePath = $input.path }
if (-not $filePath) { $filePath = $input.filePath }

if ([string]::IsNullOrWhiteSpace($filePath)) {
    Write-Output '{}'
    exit 0
}

$normalized = $filePath -replace '\\', '/'
if ($normalized -notmatch 'Tests/Rules/.+\.tests\.ps1$') {
    Write-Output '{}'
    exit 0
}

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$testFile = Join-Path $repoRoot ($filePath -replace '/', '\')
if (-not (Test-Path $testFile)) {
    $testFile = $filePath
}

# Ensure module is built (fast no-op if already built)
$buildScript = Join-Path $repoRoot 'build.ps1'
if (Test-Path $buildScript) {
    & $buildScript *> $null
}

$pester = Get-Module -ListAvailable Pester |
    Where-Object { $_.Version -ge [version]'5.3.0' -and $_.Version -lt [version]'6.0.0' } |
    Sort-Object Version -Descending |
    Select-Object -First 1

if (-not $pester) {
    $result = @{
        additional_context = @(
            'Pester 5.x is not installed. Run: Install-Module Pester -RequiredVersion 5.7.1 -Force -Scope CurrentUser -SkipPublisherCheck'
        )
    }
    Write-Output ($result | ConvertTo-Json -Compress)
    exit 0
}

Import-Module $pester -Force

$testModulePath = Join-Path $repoRoot 'out'
$savedModulePath = $env:PSModulePath
try {
    $env:PSModulePath = "$testModulePath$([IO.Path]::PathSeparator)$env:PSModulePath"
    $pesterResult = Invoke-Pester -Path $testFile -CI -PassThru
}
finally {
    $env:PSModulePath = $savedModulePath
}

$summary = "Pester hook: $($pesterResult.TotalCount) tests, $($pesterResult.FailedCount) failed, $($pesterResult.PassedCount) passed in $(Split-Path $testFile -Leaf)"
if ($pesterResult.FailedCount -gt 0) {
    $summary += '. Fix failures before continuing.'
}

Write-Output (@{ additional_context = @($summary) } | ConvertTo-Json -Compress)
exit 0
