# Allowlist shell commands for contributor-kit guardrails.
# Receives hook JSON on stdin; returns permission JSON on stdout.

$ErrorActionPreference = 'Stop'

$stdin = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($stdin)) {
    Write-Output '{"permission":"allow"}'
    exit 0
}

try {
    $payload = $stdin | ConvertFrom-Json
}
catch {
    Write-Output '{"permission":"allow"}'
    exit 0
}

$command = [string]$payload.command
if ([string]::IsNullOrWhiteSpace($command)) {
    Write-Output '{"permission":"ask"}'
    exit 0
}

$trimmed = $command.Trim()

# Allowed patterns (repo-scoped contributor workflow)
$allowedPatterns = @(
    '^\.\build\.ps1(\s|$)',
    '^\./build\.ps1(\s|$)',
    '^build\.ps1(\s|$)',
    '^Invoke-Pester\b',
    '^git\s+(status|diff|log|branch|checkout|switch|add|commit|push|fetch|pull|show|rev-parse)\b',
    '^(Get-ChildItem|Get-Content|Get-Module|Import-Module|Select-Object|Format-Table|Write-Host|Write-Output|Test-Path|Resolve-Path|Split-Path|Join-Path|Set-Location|cd\s|pwd\b)',
    '^(dir|ls)(\s|$)',
    '^powershell(\.exe)?\s',
    '^pwsh(\.exe)?\s'
)

foreach ($pattern in $allowedPatterns) {
    if ($trimmed -match $pattern) {
        Write-Output '{"permission":"allow"}'
        exit 0
    }
}

# Explicitly blocked patterns
$blockedPatterns = @(
    '\bcurl\b',
    '\bwget\b',
    '\bInvoke-WebRequest\b',
    '\bInvoke-RestMethod\b',
    '\bnpm\s+install\b',
    '\bpip\s+install\b',
    '\bRemove-Item\b.+-Recurse',
    '\bgit\s+push\s+--force\b',
    '\bgit\s+reset\s+--hard\b'
)

foreach ($pattern in $blockedPatterns) {
    if ($trimmed -match $pattern) {
        $deny = @{
            permission    = 'deny'
            user_message  = "Command blocked by contributor-kit hook: $trimmed"
            agent_message = 'This command is outside the approved contributor workflow. Use git, .\build.ps1, or Invoke-Pester.'
        }
        Write-Output ($deny | ConvertTo-Json -Compress)
        exit 2
    }
}

# Unknown commands: ask user (fail-safe for demo)
$ask = @{
    permission    = 'ask'
    user_message  = "Command not on contributor-kit allowlist: $trimmed"
    agent_message = 'Request approval or use an allowed command: .\build.ps1, Invoke-Pester, or git (status/diff/checkout/commit).'
}
Write-Output ($ask | ConvertTo-Json -Compress)
exit 0
