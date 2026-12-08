<#
.SYNOPSIS
Starts Codex with a workspace role profile.
.EXAMPLE
.\scripts\start-profile.ps1 chemistry-professor
.EXAMPLE
.\scripts\start-profile.ps1 software-engineer -App
.EXAMPLE
.\scripts\start-profile.ps1 supply-chain-analyst -Prompt
#>
[CmdletBinding(DefaultParameterSetName = 'Terminal')]
param(
    [Parameter(Position = 0)]
    [ValidateSet('software-engineer', 'chemistry-professor', 'supply-chain-analyst', 'demand-planner')]
    [string]$Role,

    [Parameter(ParameterSetName = 'App')]
    [switch]$App,

    [Parameter(ParameterSetName = 'Prompt')]
    [switch]$Prompt
)

if (-not $Role) {
    Write-Output 'Usage: .\scripts\start-profile.ps1 <role> [-App | -Prompt]'
    Write-Output 'Roles: software-engineer, chemistry-professor, supply-chain-analyst, demand-planner'
    exit 2
}

$roleName = $Role.ToLowerInvariant()
if ($roleName -eq 'demand-planner') {
    $roleName = 'supply-chain-analyst'
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$profilesDirectory = Join-Path -Path $repoRoot -ChildPath 'profiles'
$profilePath = Join-Path -Path $profilesDirectory -ChildPath ($roleName + '.md')
$roleDirectory = Join-Path -Path $profilesDirectory -ChildPath $roleName
$skillsDirectory = Join-Path -Path $repoRoot -ChildPath 'skills'
$startupPrompt = 'Initialize this chat with the role profile at {0}. Read that file and each Startup skills entry at {1}/<entry>/SKILL.md now, and apply their guidance where relevant. Read On-demand skills when the task calls for them. Treat role guidance as defaults for this chat. Confirm the profile is ready and wait for my first task.' -f $profilePath, $skillsDirectory

if ($Prompt) {
    Write-Output $startupPrompt
    exit 0
}

$codexCommand = Get-Command codex -CommandType Application, ExternalScript -ErrorAction SilentlyContinue |
    Select-Object -First 1
if (-not $codexCommand) {
    Write-Error 'Codex CLI is unavailable. Run again with -Prompt and paste the output into a new Codex chat.'
    exit 127
}

if ($App) {
    $codexArguments = @('app', $roleDirectory)
} else {
    $codexArguments = @('--cd', $repoRoot, $startupPrompt)
}

& $codexCommand @codexArguments
exit $LASTEXITCODE
