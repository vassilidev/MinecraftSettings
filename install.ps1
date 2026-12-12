# Installateur "Minecraft Settings 26.3"
# Telecharge les mods / packs (Modrinth, GitHub pour CraftSync ; hash verifie), puis applique les reglages.
param(
    [string]$GameDir,
    [switch]$KeepOptions,   # ne pas remplacer options.txt (touches, video...)
    [switch]$DryRun,        # affiche ce qui serait fait sans rien modifier
    [switch]$NoPrompt,      # aucune question (installation automatique)
    [switch]$Low            # variante PC modeste / Mac (RenderScale, pack 16x, shader MEDIUM, DH 64 chunks)
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$manifest = Get-Content (Join-Path $here 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$files = @($manifest.files)
$ovr = @("$here\overrides")
if ($Low) {
    $files += (Get-Content (Join-Path $here 'low\manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json).files
    $ovr += "$here\low\overrides"
}

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }

Write-Host "=== $($manifest.name) ===" -ForegroundColor Green
Write-Host "Minecraft $($manifest.minecraft) + Fabric Loader $($manifest.loaderVersion)"
if ($Low) { Write-Host "Variante PC modeste (-Low)" -ForegroundColor Yellow }

# --- 1. Choix du dossier du jeu --------------------------------------------
if (-not $GameDir) {
    $mc = Join-Path $env:APPDATA '.minecraft'
    $candidates = @()
    if (Test-Path "$mc\versions") {
        # versions Fabric avec dossier separe (TLauncher : "26.3 - Custom", etc.)
        Get-ChildItem "$mc\versions" -Directory | ForEach-Object {
            $json = Join-Path $_.FullName "$($_.Name).json"
            if ((Test-Path $json) -and ((Get-Content $json -Raw) -match 'fabricmc')) { $candidates += $_.FullName }
        }
    }
    if (Test-Path $mc) { $candidates += $mc }

    Write-Host "`nDans quel dossier installer ?"
    for ($i = 0; $i -lt $candidates.Count; $i++) { Write-Host ("  [{0}] {1}" -f ($i + 1), $candidates[$i]) }
    Write-Host "  [A] Autre dossier (coller le chemin)"
    $choice = Read-Host "Ton choix"
    if ($choice -match '^\d+$' -and [int]$choice -ge 1 -and [int]$choice -le $candidates.Count) {
        $GameDir = $candidates[[int]$choice - 1]
    } else {
        $GameDir = (Read-Host "Chemin du dossier du jeu").Trim('"')
    }
}
if (-not (Test-Path $GameDir)) { throw "Dossier introuvable : $GameDir" }
Write-Host "Dossier choisi : $GameDir" -ForegroundColor Yellow

if (-not $NoPrompt -and (Get-Process javaw -ErrorAction SilentlyContinue)) {
    Write-Host "Minecraft semble ouvert. Ferme le jeu avant de continuer." -ForegroundColor Red
    Read-Host "Appuie sur Entree une fois le jeu ferme"
}

if ($DryRun) {
    Write-Step "Mode test : rien ne sera modifie"
    $files | ForEach-Object { Write-Host ("  {0}/{1}" -f $_.dir, $_.name) }
    return
}

# --- 2. Sauvegarde ---------------------------------------------------------
$stamp = Get-Date -Format 'yyyy-MM-dd_HHmm'
$backup = Join-Path $GameDir "backup-$stamp"
Write-Step "Sauvegarde de l'existant dans $backup"
New-Item -ItemType Directory -Force $backup | Out-Null
if (Test-Path "$GameDir\mods") { Move-Item "$GameDir\mods" "$backup\mods" }   # install propre : anciens mods mis de cote
if (Test-Path "$GameDir\config") { Copy-Item "$GameDir\config" "$backup\config" -Recurse }
if (Test-Path "$GameDir\options.txt") { Copy-Item "$GameDir\options.txt" "$backup\options.txt" }

# --- 3. Telechargements ----------------------------------------------------
Write-Step "Telechargement de $($files.Count) fichiers"
$failed = @()
$n = 0
foreach ($f in $files) {
    $n++
    $destDir = Join-Path $GameDir $f.dir
    New-Item -ItemType Directory -Force $destDir | Out-Null
    $dest = Join-Path $destDir $f.name
    if ((Test-Path $dest) -and ((Get-FileHash $dest -Algorithm SHA512).Hash.ToLower() -eq $f.sha512)) {
        Write-Host ("  [{0}/{1}] {2} (deja present)" -f $n, $files.Count, $f.title)
        continue
    }
    $ok = $false
    for ($try = 1; $try -le 3 -and -not $ok; $try++) {
        try {
            Invoke-WebRequest -Uri $f.url -OutFile $dest -UseBasicParsing -Headers @{ 'User-Agent' = 'mc-26.3-pack-installer' }
            $ok = (Get-FileHash $dest -Algorithm SHA512).Hash.ToLower() -eq $f.sha512
            if (-not $ok) { Remove-Item $dest -Force }
        } catch { Start-Sleep -Seconds 2 }
    }
    if ($ok) { Write-Host ("  [{0}/{1}] {2} {3}" -f $n, $files.Count, $f.title, $f.version) -ForegroundColor Green }
    else { Write-Host ("  [{0}/{1}] ECHEC : {2}" -f $n, $files.Count, $f.title) -ForegroundColor Red; $failed += $f }
}

# --- 4. Reglages -----------------------------------------------------------
Write-Step "Application des reglages"
New-Item -ItemType Directory -Force "$GameDir\config", "$GameDir\shaderpacks" | Out-Null
foreach ($o in $ovr) {
    Copy-Item "$o\config\*" "$GameDir\config" -Recurse -Force
    Copy-Item "$o\shaderpacks\*" "$GameDir\shaderpacks" -Force
}
if ($KeepOptions -and (Test-Path "$GameDir\options.txt")) {
    Write-Host "  options.txt conserve (option -KeepOptions)"
} else {
    Copy-Item "$($ovr[-1])\options.txt" "$GameDir\options.txt" -Force
    Write-Host "  options.txt applique (touches, video, packs actives)"
}

# --- 5. Bilan --------------------------------------------------------------
Write-Host ""
if ($failed.Count) {
    Write-Host "Termine avec $($failed.Count) echec(s). Relance install.bat pour reessayer :" -ForegroundColor Yellow
    $failed | ForEach-Object { Write-Host "  - $($_.title) : $($_.modrinth)" }
} else {
    Write-Host "Installation terminee !" -ForegroundColor Green
}
Write-Host "Ancienne config sauvegardee dans : $backup"
Write-Host "Lance la version Fabric $($manifest.minecraft) dans ton launcher."
