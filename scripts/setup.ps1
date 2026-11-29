param (
    [Parameter(Position=0)]
    [string]$FolderName
)

if (-not $FolderName -or $FolderName -eq ".") {
    $TargetDir = (Get-Location).Path
    $DisplayName = Split-Path -Leaf $TargetDir
} else {
    $ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $RepoRoot  = Split-Path -Parent $ScriptDir
    $DisplayName = $FolderName

    $PwdTarget = Join-Path (Get-Location).Path $FolderName
    $RepoTarget = Join-Path $RepoRoot $FolderName

    if (Test-Path -Path $PwdTarget -PathType Container) {
        $TargetDir = $PwdTarget
    } elseif (Test-Path -Path $RepoTarget -PathType Container) {
        $TargetDir = $RepoTarget
    } else {
        Write-Host "Error: Folder '$FolderName' does not exist."
        exit 1
    }
}

$EnvExamplePath = Join-Path -Path $TargetDir -ChildPath ".env.example"
$EnvPath        = Join-Path -Path $TargetDir -ChildPath ".env"

if (-not (Test-Path -Path $EnvExamplePath -PathType Leaf)) {
    Write-Host "No .env.example found in '$DisplayName'. Nothing to configure."
    exit 0
}

if (Test-Path -Path $EnvPath -PathType Leaf) {
    Write-Host "Notice: .env already exists in '$DisplayName'. Skipping to prevent overwriting."
    exit 0
}

# Function to generate a random key of a given type (alnum, hex, or base64) and length
function Get-RandomKey {
    param(
        [ValidateSet("alnum", "hex", "base64")]
        [string]$Type,
        [int]$Length
    )
    $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    if ($Type -eq "base64") {
        $bytes = [byte[]]::new($Length)
        $rng.GetBytes($bytes)
        return [Convert]::ToBase64String($bytes)
    }

    if ($Type -eq "hex") {
        $chars = "0123456789abcdef"
    } else {
        $chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    }

    $bytes = [byte[]]::new($Length)
    $rng.GetBytes($bytes)

    $result = ""
    for ($i = 0; $i -lt $Length; $i++) {
        $result += $chars[$bytes[$i] % $chars.Length]
    }
    return $result
}

$lines = Get-Content -Path $EnvExamplePath
$newLines = @()

foreach ($line in $lines) {
    if ($line -match "^([A-Za-z0-9_]+)=(.*)$" -and -not $line.StartsWith("#")) {
        $key = $matches[1]
        $val = $matches[2]

        $quote = ""
        $inner_val = $val

        if ($val -match '^"(.*)"$') {
            $quote = "`""
            $inner_val = $matches[1]
        } elseif ($val -match "^'(.*)'$") {
            $quote = "'"
            $inner_val = $matches[1]
        }

        if ($inner_val -match "^generate_random_key:(alnum|hex|base64)\|(\d+)$") {
            $keyType = $matches[1]
            $keyLength = [int]$matches[2]
            $new_key = Get-RandomKey -Type $keyType -Length $keyLength
            $newLines += "${key}=${quote}${new_key}${quote}"
        } else {
            $newLines += $line
        }
    } else {
        $newLines += $line
    }
}

# Write without BOM using UTF8
$Utf8NoBomEncoding = New-Object System.Text.UTF8Encoding $False
[System.IO.File]::WriteAllLines($EnvPath, $newLines, $Utf8NoBomEncoding)

Write-Host "Setup Completed Successfully. Created .env in '$DisplayName' with newly generated random keys."
