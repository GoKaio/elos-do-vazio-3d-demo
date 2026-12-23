# Prepara o repositorio local do GitHub para a Demo 3D de Elos do Vazio.
# NAO executa git push automaticamente — apenas inicializa/valida e exibe os comandos finais.
param(
    [string]$GitHubUser = "GoKaio",
    [string]$RepoName = "elos-do-vazio-3d-demo",
    [string]$Tag = "v0.1.0-demo",
    [switch]$IncludeSource
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoDir = Split-Path -Parent $ScriptDir
$ReleaseDir = Split-Path -Parent $RepoDir
$WorkspaceRoot = Split-Path -Parent $ReleaseDir

Write-Host "=== Preparando repositorio local: $RepoDir ===" -ForegroundColor Cyan

if ($IncludeSource) {
    $Src = Join-Path $WorkspaceRoot "godot_remake"
    $Dst = Join-Path $RepoDir "godot_remake"
    New-Item -ItemType Directory -Force -Path $Dst | Out-Null
    $log = robocopy $Src $Dst /E /XD ".godot" "__pycache__" /XF "*.mp4" "*.avi" "*.tmp" "*.pyc" /NFL /NDL /NJH /NJS /NC /NS
    if ($LASTEXITCODE -ge 8) { throw "Falha ao copiar godot_remake (codigo $LASTEXITCODE)." }
    Write-Host "Fonte godot_remake/ sincronizada (sem .godot/ e sem videos pesados)." -ForegroundColor Green
}

if (-not (Test-Path (Join-Path $RepoDir ".git"))) {
    git -C $RepoDir init -b main | Out-Null
    Write-Host "Repositorio Git local inicializado (branch main)." -ForegroundColor Green
}

$RequiredFiles = @(
    "README.md",
    "CHANGELOG_DEMO.md",
    ".gitignore",
    ".github\workflows\demo-check.yml",
    "assets\brand\logo_jogo.png",
    "assets\brand\logo_studio.png",
    "assets\brand\logo_jogo.ico",
    "docs\trailer_storyboard.md",
    "docs\trailer\trailer_thumb.png",
    "docs\SOCIAL_INSTAGRAM.md"
)
foreach ($f in $RequiredFiles) {
    $full = Join-Path $RepoDir $f
    if (-not (Test-Path $full)) {
        Write-Warning "Arquivo ausente: $f"
    }
}

Write-Host ""
Write-Host "=== Proximos comandos para publicar no GitHub (execute manualmente) ===" -ForegroundColor Yellow
Write-Host "cd `"$RepoDir`""
Write-Host "git add ."
Write-Host "git commit -m `"feat: release inicial da Demo 3D de Elos do Vazio ($Tag)`""
Write-Host "git remote add origin https://github.com/$GitHubUser/$RepoName.git"
Write-Host "git push -u origin main"
Write-Host ""
Write-Host "# Criar Release e anexar .zip, .sha256 e trailer MP4 (via GitHub CLI 'gh'):" -ForegroundColor Yellow
Write-Host "gh release create $Tag ``"
Write-Host "  `"$ReleaseDir\ElosDoVazio_3D_Demo_Windows.zip`" ``"
Write-Host "  `"$ReleaseDir\ElosDoVazio_3D_Demo_Windows.zip.sha256`" ``"
Write-Host "  `"$ReleaseDir\ElosDoVazio_3D_Demo_Trailer.mp4`" ``"
Write-Host "  --title `"Elos do Vazio 3D — Demo ($Tag)`" ``"
Write-Host "  --notes-file `"$RepoDir\CHANGELOG_DEMO.md`""
