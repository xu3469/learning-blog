param([switch] $BuildOnly)

$ErrorActionPreference = 'Stop'
$blogRoot = Split-Path -Parent $PSScriptRoot
$toolsPath = Join-Path $blogRoot '.local-tools'
$quartzVersion = '5.5.0'
$quartzPath = Join-Path $toolsPath "quartz-$quartzVersion"
$quartzCli = Join-Path $quartzPath 'quartz/bootstrap-cli.mjs'
$dependenciesReady = Join-Path $quartzPath 'node_modules/.blog-ready'
$configPath = Join-Path $blogRoot 'quartz.config.yaml'
$contentPath = Join-Path $blogRoot 'vault/site'
$outputPath = Join-Path $blogRoot 'public'

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    throw 'Install Node.js 24 LTS before running this script.'
}

if (-not (Test-Path -LiteralPath $quartzCli -PathType Leaf)) {
    New-Item -ItemType Directory -Path $toolsPath -Force | Out-Null
    git clone --depth 1 --branch "v$quartzVersion" --single-branch https://github.com/jackyzha0/quartz.git $quartzPath
    if ($LASTEXITCODE -ne 0) { throw 'Could not download Quartz.' }
}

Push-Location -LiteralPath $quartzPath
try {
    if (-not (Test-Path -LiteralPath $dependenciesReady -PathType Leaf)) {
        $npm = Get-Command npm.cmd -ErrorAction SilentlyContinue
        if (-not $npm) { throw 'Install Node.js 24 LTS with npm to install Quartz dependencies.' }
        & $npm.Source ci --no-audit --no-fund --cache (Join-Path $toolsPath 'npm-cache')
        if ($LASTEXITCODE -ne 0) { throw 'Could not install Quartz dependencies.' }
        New-Item -ItemType File -Path $dependenciesReady | Out-Null
    }

    node $quartzCli plugin install --config $configPath
    if ($LASTEXITCODE -ne 0) { throw 'Could not prepare Quartz plugins.' }

    $buildArgs = @('build', '--config', $configPath, '--directory', $contentPath, '--output', $outputPath)
    if (-not $BuildOnly) { $buildArgs += '--serve' }
    node $quartzCli @buildArgs
    if ($LASTEXITCODE -ne 0) { throw 'Quartz build failed.' }
    if (-not (Test-Path -LiteralPath (Join-Path $outputPath 'index.html') -PathType Leaf)) {
        throw 'Homepage missing. Check the publish property in vault/site/index.md.'
    }
} finally {
    Pop-Location
}
