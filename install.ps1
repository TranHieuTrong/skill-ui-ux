param(
    [ValidateSet("all", "ui-ux-pro-max", "knowns-ui", "ui-master", "ui-skills")]
    [string[]]$Target = @("all"),
    [switch]$OnlyMaster
)

$ErrorActionPreference = "Stop"

$dstRoot = Join-Path $HOME ".gemini\config\skills"
$absRoot = $dstRoot -replace '\\', '/'
New-Item -ItemType Directory -Force -Path $dstRoot | Out-Null

$hasPy3 = [bool](Get-Command python3 -ErrorAction SilentlyContinue)
$hasPy = [bool](Get-Command python -ErrorAction SilentlyContinue)
if (-not $hasPy3 -and -not $hasPy) {
    Write-Warning "Python 3 not found in PATH; search.py in ui-ux-pro-max requires Python 3."
}

function Assert-Command {
    param([string]$Name, [string]$Hint)
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "Missing '$Name'. $Hint"
    }
}

function Install-UiUxProMax {
    Assert-Command -Name "npm" -Hint "Install Node.js first."
    Write-Host "[ui-ux-pro-max] Installing via ui-ux-pro-max-cli..."
    npm install -g ui-ux-pro-max-cli
    if ($LASTEXITCODE -ne 0) { throw "Failed to install ui-ux-pro-max-cli." }

    $tmpDir = Join-Path $env:TEMP ("uipro-install-" + [guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
    try {
        Push-Location $tmpDir
        try {
            uipro init --ai antigravity
            if ($LASTEXITCODE -ne 0) { throw "uipro init --ai antigravity failed." }
        }
        finally {
            Pop-Location
        }

        $srcDir = $null
        foreach ($candidate in @(
            (Join-Path $tmpDir ".agents\skills\ui-ux-pro-max"),
            (Join-Path $tmpDir ".agent\skills\ui-ux-pro-max")
        )) {
            if (Test-Path (Join-Path $candidate "SKILL.md")) {
                $srcDir = $candidate
                break
            }
        }
        if (-not $srcDir) {
            $found = Get-ChildItem -Path $tmpDir -Recurse -Filter "SKILL.md" -Force | Select-Object -First 1
            if ($found) { $srcDir = $found.Directory.FullName }
        }
        if (-not $srcDir) { throw "Could not locate ui-ux-pro-max SKILL.md in temp output." }

        $dstDir = Join-Path $dstRoot "ui-ux-pro-max"
        if (Test-Path $dstDir) { Remove-Item -Recurse -Force $dstDir }
        Copy-Item -Recurse -Force $srcDir $dstDir

        $skillMd = Join-Path $dstDir "SKILL.md"
        $content = Get-Content -Path $skillMd -Raw -Encoding UTF8
        $content = $content -replace '\.agents?/skills/ui-ux-pro-max', "$absRoot/ui-ux-pro-max"
        if (-not $hasPy3 -and $hasPy) {
            $content = $content -replace '\bpython3\s+', 'python '
        }
        Set-Content -Path $skillMd -Value $content -NoNewline -Encoding UTF8
    }
    finally {
        if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir }
    }
}

function Install-KnownsUi {
    Assert-Command -Name "npx" -Hint "Install Node.js first."
    Write-Host "[knowns-ui] Installing via npx knowns-ui@latest skill..."
    $tmpDir = Join-Path $env:TEMP ("knowns-ui-install-" + [guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
    try {
        Push-Location $tmpDir
        try {
            npx -y knowns-ui@latest skill
            if ($LASTEXITCODE -ne 0) { throw "npx knowns-ui@latest skill failed." }
        }
        finally {
            Pop-Location
        }

        $skillFile = Get-ChildItem -Path $tmpDir -Recurse -Filter "SKILL.md" -Force | Select-Object -First 1
        if (-not $skillFile) { throw "Could not locate knowns-ui SKILL.md in temp output." }

        $dstDir = Join-Path $dstRoot "knowns-ui"
        if (Test-Path $dstDir) { Remove-Item -Recurse -Force $dstDir }
        Copy-Item -Recurse -Force $skillFile.Directory.FullName $dstDir
    }
    finally {
        if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir }
    }
}

function Install-UiMaster {
    Write-Host "[ui-master] Syncing from repo..."
    $srcDir = Join-Path $PSScriptRoot "skills\ui-master"
    if (-not (Test-Path (Join-Path $srcDir "SKILL.md"))) {
        throw "Missing repo skill source at $srcDir"
    }

    $dstDir = Join-Path $dstRoot "ui-master"
    if (Test-Path $dstDir) { Remove-Item -Recurse -Force $dstDir }
    Copy-Item -Recurse -Force $srcDir $dstDir

    $skillMd = Join-Path $dstDir "SKILL.md"
    $content = Get-Content -Path $skillMd -Raw -Encoding UTF8
    $content = $content.Replace("~/.gemini/config/skills", $absRoot)
    Set-Content -Path $skillMd -Value $content -NoNewline -Encoding UTF8
}

function Install-UiSkills {
    Assert-Command -Name "git" -Hint "Install Git first."
    Write-Host "[ui-skills] Installing individual sub-skills from ibelick/ui-skills..."
    $tmpDir = Join-Path $env:TEMP ("ui-skills-install-" + [guid]::NewGuid().ToString("N"))
    try {
        git clone --depth 1 https://github.com/ibelick/ui-skills.git $tmpDir
        if ($LASTEXITCODE -ne 0) { throw "git clone ibelick/ui-skills failed." }

        $skillFiles = Get-ChildItem -Path $tmpDir -Recurse -Filter "SKILL.md" -Force |
            Where-Object { $_.FullName -notmatch '[\\/](\.git|node_modules)[\\/]' }

        if (-not $skillFiles) { throw "No SKILL.md found in ibelick/ui-skills." }

        foreach ($file in $skillFiles) {
            $dir = $file.Directory
            $dstDir = Join-Path $dstRoot $dir.Name
            if (Test-Path $dstDir) { Remove-Item -Recurse -Force $dstDir }
            Copy-Item -Recurse -Force $dir.FullName $dstDir
        }
    }
    finally {
        if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir }
    }
}

if ($OnlyMaster) {
    $selected = @("ui-master")
}
elseif ($Target -contains "all") {
    $selected = @("ui-ux-pro-max", "knowns-ui", "ui-master")
    if ($Target -contains "ui-skills") { $selected += "ui-skills" }
}
else {
    $selected = $Target | Select-Object -Unique
}

foreach ($item in $selected) {
    switch ($item) {
        "ui-ux-pro-max" { Install-UiUxProMax }
        "knowns-ui"     { Install-KnownsUi }
        "ui-master"     { Install-UiMaster }
        "ui-skills"     { Install-UiSkills }
    }
}

Write-Host ""
Write-Host "Installed global skills in ${dstRoot}:"
Get-ChildItem -Path $dstRoot -Directory | Sort-Object Name | ForEach-Object {
    if (Test-Path (Join-Path $_.FullName "SKILL.md")) {
        Write-Host " - /$($_.Name)"
    }
}
Write-Host ""
Write-Host "Done. Mo chat moi trong Antigravity de su dung."
