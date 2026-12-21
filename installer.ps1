# =====================================================================
#  Kit MXS - Lenovo Yoga 7 (Ryzen 5 7535U / Radeon 660M integree)
#  1. Installe la snapshot MX Simulator 2026-05-14-1684 (fichiers\mx-2026-05-14-1684.exe)
#  2. Installe MXS Remastered (fichiers\opengl32.dll, dans le dossier du jeu)
#  3. Regle MX Simulator + MXS Remastered pour la Radeon 660M
#  4. (option -Lancer) lance le jeu
#  Ne touche PAS : nom, numero, moto, skins, setup suspension, touches/manette, licence.
#  Tout ce qui est remplace est sauvegarde ; -Restore remet tout comme avant.
#
#  Usage :  installer.ps1 [-Auto] [-Lancer] [-Restore] [-GameDir <dossier du jeu>]
#    -Auto   : aucune question (pour Claude). Codes de sortie : 0 ok, 1 erreur,
#              2 jeu ouvert, 3 jeu introuvable, 4 config absente (lancer le jeu 1 fois)
# =====================================================================
param([switch]$Restore, [switch]$Auto, [switch]$Lancer, [string]$GameDir)
$ErrorActionPreference = 'Stop'
$SnapshotName = 'mx-2026-05-14-1684.exe'

# ---------- Reglages MX Simulator (fichier %LOCALAPPDATA%\MX Simulator\config) ----------
$gameData = [ordered]@{
  # Sol : textures du sol en 2048 (priorite du preset, rend le terrain net)
  'ground_texture_dim_new'    = '2048x2048'
  'ground_texture_levels'     = 'ExtraLow+Low+Mid+High'
  'ground_texture_update_rate'= '1.000000'
  'ground_mipmaps'            = 'Yes'
  'ground_mesh_dim'           = '16x16'
  'ground_detail'             = '60.000000'   # 90 sur un gros PC
  # Modeles : textures compressees = beaucoup moins de memoire (la 660M partage la RAM)
  'texture_compress'          = 'Yes'
  'model_detail'              = '50.000000'   # 75 sur un gros PC
  'model_texture_detail'      = '8.000000'    # 9 sur un gros PC
  'roost_density'             = '0.000000'    # la poussiere est geree par MXS Remastered
  'treadmark_limit'           = '30000.000000'
  'terrain_resync_rate'       = '0.000000'
  'lens_flare'                = 'No'          # MXS Remastered cache deja le flare du jeu
  'reflections'               = 'No'
  'draw_fps'                  = '1'           # affiche les FPS en haut a gauche
  # Camera du preset
  'fov'                       = '86.000000'
  'first_person_height'       = '0.000000'
  'first_person_angle'        = '0.000000'
  'first_person_gimbal'       = '0.000000'
  'third_person_height'       = '4.000000'
  'third_person_distance'     = '11.000000'
}

# ---------- Preset MXS Remastered, version Radeon 660M ----------
$modData = [ordered]@{
  'Presets' = [ordered]@{ 'Active'='1' }
  'General' = [ordered]@{
    'Enabled'='1'
    'MenuKey'='0x45'
    'ToggleKey'='0x77'
  }
  'Graphics' = [ordered]@{
    'ToggleKey'='0x76'
    'Shaders'='1'
    'TimeOfDay'='-1'
    'MoveSun'='1'
    'NightBrightness'='1'
    'HideGameFlare'='1'
    'Shadows'='0.6'
    'ShadowLength'='6'
    'ShadowMap'='0'
    'ShadowDistanceM'='15'
    'ShadowResolution'='0'
    'ShadowBikes'='1'
    'ShadowObjects'='0'
    'ShadowGround'='1'
    'GroundBrightness'='1'
    'DirtColor'='1'
    'DirtShade'='0'
    'TilledDirt'='0'
    'RealisticDirt'='0'
    'DirtDepth'='0'
    'LooseDirt'='0'
    'TreadPrints'='0'
    'RiderBikeDetail'='0'
    'SunLighting'='0'
    'Reflections'='0'
    'BikeSharpness'='0'
    'JerseyFlow'='0'
    'JerseyUntuck'='0'
    'JerseyLooseMinutes'='5'
    'JerseyFit'='0'
    'SupermanTrick'='0'
    'NacNacTrick'='0'
    'TearOff'='0'
    'GoggleDirt'='0'
    'GoggleDirtMinutes'='2'
    'ShadowSoftness'='0'
    'Headlight'='0.8'
    'HeadlightBeamDeg'='22'
    'HeadlightAimDeg'='0'
    'AmbientOcclusion'='0'
    'SunRays'='0'
    'Bloom'='0.25'
    'Exposure'='0'
    'Contrast'='0'
    'Saturation'='0'
    'Vignette'='0.2'
    'AntiAliasing'='1'
    'Sharpen'='0.3'
    'Anisotropy'='4'
    'Trilinear'='1'
    'TextureLodBias'='0'
    'DirtDetail'='0.4'
    'DirtScale'='1'
    'TireMarks'='0.5'
    'MarkCacheSegs'='15000'
    'MarkDepth'='0.5'
    'MarksEveryBike'='0'
    'HeadlightEveryBike'='0'
    'HeadlightColor'='0'
    'StadiumLights'='0'
    'LightsGlow'='1'
    'LightsGlowSize'='1'
    'LightsGround'='0'
    'LightsReachM'='30'
    'LightsColor'='0'
    'DirtTexture'='0'
    'UltraGraphics'='0'
    'TireDirt'='0.5'
    'BikeDirt'='0.5'
    'RiderDirt'='0.5'
    'Roost'='0'
    'RoostDust'='0.4'
    'RoostEveryBike'='0'
    'MotionBlur'='0'
    'DepthOfField'='0'
    'DofFocus'='0'
  }
  'Replay' = [ordered]@{
    'GoProCameras'='0'
    'ThirdPersonLock'='0'
    'Controls'='1'
    'GoProMount'='0'
    'Distance'='4.5'
    'Height'='1.55'
    'PitchDeg'='12'
    'HelmetHeight'='0.7'
    'HelmetForward'='0'
    'HelmetTiltDeg'='20'
    'SideHeight'='0.35'
    'SideForward'='-0.6'
    'SideTiltDeg'='5'
    'SideOut'='0.6'
    'ChestHeight'='-0.55'
    'ChestForward'='0.45'
    'ChestTiltDeg'='10'
    'HelmetSmoothing'='0.3'
    'HelmetLevel'='0'
  }
  'Look' = [ordered]@{
    'ControllerLook'='1'
    'LookSideDeg'='90'
    'LookTurnSpeed'='12'
    'ApexLook'='0'
    'ApexSpeed'='2.5'
    'ApexAnticipation'='0'
    'LookSideForward'='0'
    'LookSideHeight'='0'
    'LookBackForward'='0'
    'LookBackHeight'='0'
  }
  'Other' = [ordered]@{
    'FullscreenWindow'='1'
    'MenuColor'='CE121A'
    'MenuDarkColor'='0E0E10'
    'HidePitBoard'='0'
    'HideGameSpeedometer'='0'
    'HideCursor'='0'
    'DabIndicator'='0'
    'LapTimer'='0'
    'RacingFlags'='0'
    'Standings'='0'
    'StandingsSkin'='0'
    'StandingsView'='0'
    'StandingsPages'='0'
    'StandingsPopups'='0'
    'Speedometer'='0'
    'SpeedometerUnits'='0'
    'GamerTags'='0'
    'GamerTagDistance'='60'
    'GamerTagSize'='1'
    'GamerTagPlace'='1'
    'BrakeSqueal'='0'
    'DirtSlide'='0.6'
    'WindSound'='0.5'
    'DabSticky'='0'
    'FadeMenu'='1'
    'MenuOpacity'='1'
  }
  'Camera' = [ordered]@{
    'CustomCamera'='0'
    'CameraAngleDeg'='8'
    'HeadForward'='0'
    'HeadHeight'='0'
    'HideOwnBody'='0'
    'ArmFade'='0'
    'HillTilt'='0'
  }
  'Smoothing' = [ordered]@{
    'RotationResponse'='14'
    'MaxLagDeg'='12'
  }
  'Leveling' = [ordered]@{
    'HorizonLock'='0.6'
    'PitchLock'='0.5'
    'MaxRollCorrectionDeg'='90'
    'Steadiness'='0.6'
    'LeanLimiter'='0'
    'KeepFrontInView'='0'
    'KeepViewMethod'='1'
  }
  'Air' = [ordered]@{
    'AirLooseness'='0.6'
    'WhipLock'='0'
  }
  'Neck' = [ordered]@{
    'VerticalResponse'='20'
    'MaxVerticalLag'='0.05'
    'CompressionPerG'='0.012'
    'SpringHz'='3'
    'DampingRatio'='0.5'
    'MaxCompression'='0.07'
    'MaxExtension'='0.04'
    'NodDegPerMeter'='40'
    'AccelFilterHz'='12'
  }
  'Weather' = [ordered]@{
    'Weather'='0'
    'Rain'='0'
    'Rainfall'='0.6'
    'RainWind'='0.15'
    'Wetness'='0.75'
    'Puddles'='0.5'
    'Reflections'='0.8'
    'RainSound'='0.6'
    'WaterSpray'='0.6'
    'ScreenDrops'='0'
    'Lightning'='0'
    'LightningSound'='0.7'
    'Snow'='0'
    'SnowAmount'='0.75'
    'SnowDepth'='0.5'
    'Snowfall'='0.5'
    'Wind'='0.2'
    'SnowSound'='0.6'
    'SnowTires'='0.6'
    'LeafAmount'='0.6'
    'LeafFall'='0.4'
    'LeafWind'='0.3'
    'LeafRoost'='0.7'
  }
}

# =====================================================================
$latin1   = [Text.Encoding]::GetEncoding(28591)   # lit/ecrit les octets tels quels
$kitDir   = $PSScriptRoot
$srcDir   = Join-Path $kitDir 'fichiers'
$cfgDir   = Join-Path $env:LOCALAPPDATA 'MX Simulator'
$gameCfg  = Join-Path $cfgDir 'config'
$modDir   = Join-Path $env:LOCALAPPDATA 'MXS Remastered'
$modIni   = Join-Path $modDir 'MXS_REMASTERED.ini'
$suffix   = '.avant-kit'
$created  = $modIni + '.cree-par-kit'
$alimFile = Join-Path $cfgDir 'kit-alimentation.txt'

function Say([string]$t, [string]$c = 'Gray') { Write-Host $t -ForegroundColor $c }
function Wait-End { if (-not $Auto) { Write-Host ''; Read-Host 'Appuie sur Entree pour fermer' | Out-Null } }
function Stop-Kit([int]$code, [string]$msg) { if ($msg) { Say $msg 'Red' }; Wait-End; exit $code }

function Read-Text([string]$Path) {
  if (-not (Test-Path -LiteralPath $Path)) { return @{ Lines = @(); Nl = "`r`n" } }
  $t = [IO.File]::ReadAllText($Path, $latin1)
  $nl = "`n"; if ($t.Contains("`r`n")) { $nl = "`r`n" }
  $t = $t.TrimEnd("`r", "`n"); $lines = @()
  if ($t.Length -gt 0) { $lines = $t -split "`r?`n" }
  return @{ Lines = $lines; Nl = $nl }
}
function Write-Text([string]$Path, [string[]]$Lines, [string]$Nl) {
  [IO.File]::WriteAllText($Path, (($Lines -join $Nl) + $Nl), $latin1)
}
function Set-IniValues([string[]]$Lines, $Data) {
  $list = New-Object System.Collections.Generic.List[string]
  foreach ($l in $Lines) { $list.Add($l) }
  foreach ($section in $Data.Keys) {
    $start = -1
    for ($i = 0; $i -lt $list.Count; $i++) { if ($list[$i].Trim() -ieq "[$section]") { $start = $i; break } }
    if ($start -lt 0) { $list.Add("[$section]"); $start = $list.Count - 1 }
    $end = $list.Count
    for ($i = $start + 1; $i -lt $list.Count; $i++) { if ($list[$i].TrimStart().StartsWith('[')) { $end = $i; break } }
    $kv = $Data[$section]
    foreach ($key in $kv.Keys) {
      $found = $false
      for ($i = $start + 1; $i -lt $end; $i++) {
        if ($list[$i] -match '^\s*([^=\[]+?)\s*=' -and $Matches[1] -ieq $key) { $list[$i] = "$key=$($kv[$key])"; $found = $true; break }
      }
      if (-not $found) { $list.Insert($end, "$key=$($kv[$key])"); $end++ }
    }
  }
  return ,$list.ToArray()
}
function Set-FlatValues([string[]]$Lines, $Data) {
  $list = New-Object System.Collections.Generic.List[string]
  foreach ($l in $Lines) { $list.Add($l) }
  foreach ($key in $Data.Keys) {
    $found = $false
    for ($i = 0; $i -lt $list.Count; $i++) {
      if ($list[$i] -match '^([^=]+)=' -and $Matches[1] -ieq $key) { $list[$i] = "$key=$($Data[$key])"; $found = $true; break }
    }
    if (-not $found) { $list.Add("$key=$($Data[$key])") }
  }
  return ,$list.ToArray()
}
function Test-GameDir([string]$p) {
  if (-not $p) { return $false }
  $p = $p.Trim().Trim('"')
  if (-not (Test-Path -LiteralPath $p -PathType Container)) { return $false }
  $exe = (Test-Path -LiteralPath (Join-Path $p 'MX Simulator.exe')) -or (Test-Path -LiteralPath (Join-Path $p 'mx.exe'))
  if (-not $exe) { return $false }
  # un vrai dossier de jeu, pas juste un exe copie sur le Bureau
  return (Test-Path -LiteralPath (Join-Path $p 'CREDITS.TXT')) -or (Test-Path -LiteralPath (Join-Path $p 'uninstall.exe')) -or [bool](Get-ChildItem -LiteralPath $p -Filter *.saf -File -ErrorAction SilentlyContinue | Select-Object -First 1)
}
function Find-GameDir {
  if ($GameDir) {
    $g = $GameDir.Trim().Trim('"')
    if ($g -match '\.(exe|lnk)$') { $g = Split-Path $g -Parent }   # on accepte aussi le chemin de l'exe
    if (Test-GameDir $g) { return $g } else { return $null }
  }
  $c = New-Object System.Collections.Generic.List[string]
  # 1) jeu ouvert : son chemin
  Get-Process -Name 'MX Simulator', 'mx' -ErrorAction SilentlyContinue | ForEach-Object { try { if ($_.Path) { $c.Add((Split-Path $_.Path -Parent)) } } catch {} }
  # 2) registre de desinstallation
  foreach ($k in 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
                 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
                 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*') {
    Get-ItemProperty $k -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like '*MX Simulator*' } | ForEach-Object {
      if ($_.InstallLocation) { $c.Add($_.InstallLocation) }
      if ($_.UninstallString) { try { $c.Add((Split-Path ($_.UninstallString.Trim().Trim('"') -replace '"?\s+/.*$', '') -Parent)) } catch {} }
      if ($_.DisplayIcon)     { try { $c.Add((Split-Path ($_.DisplayIcon.Trim().Trim('"') -replace ',\d+$', '') -Parent)) } catch {} }
    }
  }
  # 3) raccourcis (menu Demarrer, Bureau, barre des taches)
  try {
    $sh = New-Object -ComObject WScript.Shell
    $places = @([Environment]::GetFolderPath('StartMenu'), [Environment]::GetFolderPath('CommonStartMenu'),
                [Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('CommonDesktopDirectory'),
                (Join-Path $env:APPDATA 'Microsoft\Internet Explorer\Quick Launch'))
    foreach ($pl in $places) {
      if (-not $pl -or -not (Test-Path -LiteralPath $pl)) { continue }
      Get-ChildItem -LiteralPath $pl -Filter *.lnk -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
        try { $t = $sh.CreateShortcut($_.FullName).TargetPath; if ($t -match '(?i)\\(MX Simulator|mx)[^\\]*\.exe$') { $c.Add((Split-Path $t -Parent)) } } catch {}
      }
    }
  } catch {}
  # 4) emplacements classiques sur tous les disques
  $drives = Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -ErrorAction SilentlyContinue | ForEach-Object { $_.DeviceID + '\' }
  foreach ($d in $drives) {
    foreach ($sub in 'Program Files (x86)\MX Simulator', 'Program Files\MX Simulator', 'MX Simulator', 'Games\MX Simulator', 'Jeux\MX Simulator', 'mxsimulator') { $c.Add((Join-Path $d $sub)) }
  }
  $c.Add((Join-Path $env:LOCALAPPDATA 'Programs\MX Simulator')); $c.Add((Join-Path $env:USERPROFILE 'MX Simulator'))
  foreach ($p in $c) { if (Test-GameDir $p) { return $p.Trim().Trim('"') } }
  # 5) dernier recours : recherche sur les disques (3 niveaux de dossiers)
  Say 'Recherche du jeu sur les disques (ca peut prendre une minute)...' 'Yellow'
  foreach ($d in $drives) {
    $hit = Get-ChildItem -LiteralPath $d -Filter 'MX Simulator.exe' -Recurse -Depth 3 -File -ErrorAction SilentlyContinue | Where-Object { Test-GameDir $_.DirectoryName } | Select-Object -First 1
    if ($hit) { return $hit.DirectoryName }
  }
  foreach ($d in $drives) {
    $hit = Get-ChildItem -LiteralPath $d -Filter 'mx.exe' -Recurse -Depth 3 -File -ErrorAction SilentlyContinue | Where-Object { Test-GameDir $_.DirectoryName } | Select-Object -First 1
    if ($hit) { return $hit.DirectoryName }
  }
  return $null
}

# Script des fichiers du jeu (lance en administrateur si le dossier du jeu est protege)
$gameOps = @'
param([string]$Dir, [string]$Src, [string]$Snap, [switch]$Restore)
$ErrorActionPreference = 'Stop'
$exes = 'MX Simulator.exe', 'mx.exe'
function Bak([string]$n) { Join-Path $Dir (([IO.Path]::GetFileNameWithoutExtension($n)) + ' (avant kit)' + [IO.Path]::GetExtension($n)) }
$dll = Join-Path $Dir 'opengl32.dll'; $dllMark = $dll + '.ajoute-par-kit'
try {
  if ($Restore) {
    foreach ($e in $exes) { $b = Bak $e; if (Test-Path -LiteralPath $b) { Copy-Item -LiteralPath $b -Destination (Join-Path $Dir $e) -Force; Remove-Item -LiteralPath $b -Force } }
    $b = Bak 'opengl32.dll'
    if (Test-Path -LiteralPath $b) { Copy-Item -LiteralPath $b -Destination $dll -Force; Remove-Item -LiteralPath $b -Force }
    elseif (Test-Path -LiteralPath $dllMark) { Remove-Item -LiteralPath $dll -Force -ErrorAction SilentlyContinue; Remove-Item -LiteralPath $dllMark -Force }
    exit 0
  }
  foreach ($e in $exes) { $p = Join-Path $Dir $e; $b = Bak $e; if ((Test-Path -LiteralPath $p) -and -not (Test-Path -LiteralPath $b)) { Copy-Item -LiteralPath $p -Destination $b } }
  $b = Bak 'opengl32.dll'
  if (Test-Path -LiteralPath $dll) { if (-not (Test-Path -LiteralPath $b) -and -not (Test-Path -LiteralPath $dllMark)) { Copy-Item -LiteralPath $dll -Destination $b } }
  else { Set-Content -LiteralPath $dllMark -Value 'opengl32.dll (MXS Remastered) ajoute par le kit' }
  $s = Join-Path $Src $Snap
  foreach ($t in @($Snap) + $exes) { Copy-Item -LiteralPath $s -Destination (Join-Path $Dir $t) -Force }
  Copy-Item -LiteralPath (Join-Path $Src 'opengl32.dll') -Destination $dll -Force
  exit 0
} catch { Write-Host $_.Exception.Message; exit 1 }
'@

function Invoke-GameOps([string]$Dir, [switch]$Undo) {
  $tmp = Join-Path $env:TEMP 'kit-mxs-fichiers-jeu.ps1'
  Set-Content -LiteralPath $tmp -Value $gameOps -Encoding ASCII
  $a = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$tmp`"", '-Dir', "`"$Dir`"", '-Src', "`"$srcDir`"", '-Snap', $SnapshotName)
  if ($Undo) { $a += '-Restore' }
  $writable = $true
  try { $probe = Join-Path $Dir 'kit-test-ecriture.tmp'; [IO.File]::WriteAllText($probe, 'x'); Remove-Item -LiteralPath $probe -Force } catch { $writable = $false }
  if ($writable) { $p = Start-Process powershell -ArgumentList $a -Wait -PassThru -NoNewWindow }
  else {
    Say 'Windows va demander l''autorisation administrateur (le jeu est dans Program Files) : clique sur Oui.' 'Yellow'
    $p = Start-Process powershell -ArgumentList $a -Wait -PassThru -Verb RunAs -WindowStyle Hidden
  }
  Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
  return $p.ExitCode
}

try {
  $Host.UI.RawUI.WindowTitle = 'Kit MXS - Yoga 7'
  Say '=== Kit MXS : snapshot + MXS Remastered + reglages Radeon 660M ===' 'Cyan'

  # ---- infos PC (utile pour Claude) ----
  $cpu = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name.Trim()
  $gpu = (Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name }) -join ' / '
  $ram = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 1)
  $bat = Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue | Select-Object -First 1
  $plug = 'pas de batterie'; if ($bat) { if ($bat.BatteryStatus -eq 2) { $plug = 'chargeur BRANCHE' } else { $plug = 'sur BATTERIE' } }
  $scheme = ((powercfg /getactivescheme) -replace '^[^(]*\(?', '').TrimEnd(')')
  Say "PC : $cpu | $gpu | $ram Go RAM | $plug | alimentation : $scheme"

  $dir = Find-GameDir
  if (-not $dir -and -not $Auto) {
    Say 'Je ne trouve pas MX Simulator tout seul.' 'Yellow'
    Say 'Clic droit sur le raccourci du jeu > Ouvrir l''emplacement du fichier, puis copie le chemin du dossier (barre du haut).'
    $GameDir = Read-Host 'Colle le chemin du dossier du jeu ici'
    $dir = Find-GameDir
  }
  if (-not $dir) { Stop-Kit 3 'MX Simulator introuvable. Relance avec -GameDir "<dossier qui contient MX Simulator.exe>" (clic droit sur le raccourci du jeu > Ouvrir l''emplacement du fichier).' }
  Say "Jeu : $dir"

  if (Get-Process -Name 'MX Simulator', 'mx' -ErrorAction SilentlyContinue) {
    if ($Auto) { Stop-Kit 2 'MX Simulator est ouvert : ferme le jeu puis relance.' }
    while (Get-Process -Name 'MX Simulator', 'mx' -ErrorAction SilentlyContinue) { Say 'MX Simulator est ouvert. Ferme le jeu, puis appuie sur Entree.' 'Yellow'; Read-Host | Out-Null }
  }
  Write-Host ''

  # =============================== RESTAURER ===============================
  if ($Restore) {
    if ((Invoke-GameOps $dir -Undo) -eq 0) { Say 'OK  Fichiers du jeu d''origine remis (exe + opengl32.dll).' 'Green' } else { Say 'Echec de la restauration des fichiers du jeu.' 'Red' }
    if (Test-Path -LiteralPath ($gameCfg + $suffix)) { Copy-Item -LiteralPath ($gameCfg + $suffix) -Destination $gameCfg -Force; Remove-Item -LiteralPath ($gameCfg + $suffix) -Force; Say 'OK  Reglages MX Simulator d''origine remis.' 'Green' }
    if (Test-Path -LiteralPath ($modIni + $suffix)) { Copy-Item -LiteralPath ($modIni + $suffix) -Destination $modIni -Force; Remove-Item -LiteralPath ($modIni + $suffix) -Force; Say 'OK  Reglages MXS Remastered d''origine remis.' 'Green' }
    elseif (Test-Path -LiteralPath $created) { Remove-Item -LiteralPath $modIni -Force -ErrorAction SilentlyContinue; Remove-Item -LiteralPath $created -Force; Say 'OK  Reglages MXS Remastered du kit supprimes.' 'Green' }
    if (Test-Path -LiteralPath $alimFile) { $g = (Get-Content -LiteralPath $alimFile -Raw).Trim(); if ($g) { powercfg /setactive $g | Out-Null }; Remove-Item -LiteralPath $alimFile -Force; Say 'OK  Mode d''alimentation d''origine remis.' 'Green' }
    Wait-End; exit 0
  }

  # =============================== INSTALLER ===============================
  foreach ($f in $SnapshotName, 'opengl32.dll') { if (-not (Test-Path -LiteralPath (Join-Path $srcDir $f))) { Stop-Kit 1 "Fichier manquant dans le kit : fichiers\$f" } }

  # 1-2) snapshot + MXS Remastered
  $rc = Invoke-GameOps $dir
  if ($rc -ne 0) { Stop-Kit 1 'Impossible de copier la snapshot / MXS Remastered dans le dossier du jeu (autorisation refusee ?).' }
  $want = (Get-FileHash -LiteralPath (Join-Path $srcDir $SnapshotName)).Hash
  if ((Get-FileHash -LiteralPath (Join-Path $dir 'MX Simulator.exe')).Hash -ne $want) { Stop-Kit 1 'La snapshot n''a pas ete copiee correctement.' }
  Say "OK  Snapshot installee ($SnapshotName -> MX Simulator.exe)." 'Green'
  Say 'OK  MXS Remastered installe (opengl32.dll).' 'Green'

  # 3) reglages
  if (-not (Test-Path -LiteralPath $gameCfg)) {
    Stop-Kit 4 'Pas encore de config MX Simulator : lance le jeu une fois jusqu''au menu, ferme-le, puis relance le kit.'
  }
  if (-not (Test-Path -LiteralPath ($gameCfg + $suffix))) { Copy-Item -LiteralPath $gameCfg -Destination ($gameCfg + $suffix) }
  $g = Read-Text $gameCfg
  Write-Text $gameCfg (Set-FlatValues $g.Lines $gameData) $g.Nl
  Say 'OK  Reglages graphiques MX Simulator appliques (textures du sol 2048x2048).' 'Green'

  if (-not (Test-Path -LiteralPath $modDir)) { New-Item -ItemType Directory -Path $modDir | Out-Null }
  if (Test-Path -LiteralPath $modIni) {
    if (-not (Test-Path -LiteralPath ($modIni + $suffix)) -and -not (Test-Path -LiteralPath $created)) { Copy-Item -LiteralPath $modIni -Destination ($modIni + $suffix) }
  } else { Set-Content -LiteralPath $created -Value 'cree par le kit' }
  $m = Read-Text $modIni
  Write-Text $modIni (Set-IniValues $m.Lines $modData) $m.Nl
  Say 'OK  Preset MXS Remastered (version Radeon 660M) applique.' 'Green'

  # 4) alimentation (seulement en mode interactif ; en -Auto, Claude demande)
  if (-not $Auto) {
    Write-Host ''
    $r = Read-Host 'Mettre Windows en mode "Performances elevees" ? Conseille, chargeur branche (O/N)'
    if ($r -match '^\s*[oOyY]') {
      $cur = (powercfg /getactivescheme) -replace '.*?([0-9a-fA-F\-]{36}).*', '$1'
      powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null | Out-Null
      if ($LASTEXITCODE -eq 0) { if (-not (Test-Path -LiteralPath $alimFile)) { Set-Content -LiteralPath $alimFile -Value $cur }; Say 'OK  Mode Performances elevees active.' 'Green' }
      else { Say 'Ce mode n''existe pas sur ce PC : regle plutot Parametres > Systeme > Alimentation > Mode = Performances optimales.' 'Yellow' }
    }
  }

  Write-Host ''
  if ($bat -and $bat.BatteryStatus -ne 2) { Say 'ATTENTION : le PC est sur batterie. Branche le chargeur, sinon la Radeon tourne au ralenti.' 'Yellow' }
  if ($Lancer) {
    Start-Process -FilePath (Join-Path $dir 'MX Simulator.exe') -WorkingDirectory $dir
    Say 'Jeu lance ! Les FPS s''affichent en haut a gauche. Menu MXS Remastered : touche E.' 'Cyan'
  } else {
    Say 'C''est bon ! Lance MX Simulator comme d''habitude. Menu MXS Remastered : touche E.' 'Cyan'
  }
  Say 'Pour tout remettre comme avant : RESTAURER.bat'
  Wait-End; exit 0
} catch {
  Say ('Erreur : ' + $_.Exception.Message) 'Red'
  Say 'Les fichiers d''origine sont sauvegardes : RESTAURER.bat remet tout comme avant.'
  Wait-End; exit 1
}
