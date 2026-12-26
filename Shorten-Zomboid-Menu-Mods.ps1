# Shorten Zomboid Menu Mods
# Makes Project Zomboid start faster for our server. The game loads your main menu mods,
# then loads the server's mods when you join. This turns off the menu mods that only the
# server needs. It only turns mods off: it never adds, downloads or deletes a mod.
#
# Close the game first. Your old list is backed up every time.
# To put the old list back, run it again with -Undo.
param(
    [string]$ZomboidFolder = (Join-Path $env:USERPROFILE 'Zomboid'),
    [switch]$Undo,
    [switch]$NoPause
)
$ErrorActionPreference = 'Stop'

# The mods the main menu needs: Viewpoint and its add-ons, body mods, Knox, zombie fix, Mod Manager.
$Keep = @(
    'FH'
    'SpnOpenClothBase'
    'DGVWindows3D'
    'PZVoxelStudioViewpoint'
    'ModLoadOrderSorter_b42'
    'Viewpoint'
    'ZombieBuddy'
    'DeadWorksVehicleFramework'
    'ModManager'
    'DGVCurtains'
    'SPNCC'
    'GarageWorks'
    'ImmersiveSnow'
    'TheOnlyCurePlus'
    'KnoxInventoryBeta'
    'ViewpointTrueWeathers'
    'ViewpointTrueWeathersGameplay'
    'ProjectViewpointADS'
    'ViewpointAdvancedMovement'
    'ViewpointAdvancedMovementServer'
    'ViewpointClassicCamera'
    'ViewpointTrueBallistics'
    'ViewpointUI'
    'ViewpointAdvancedThrowables'
    'ViewpointEquipmentOverlays'
    'batman_LiveWire'
    'batman_LiveWireViewpoint'
    'batman_LiveWater'
    'batman_LiveWaterViewpoint'
    'HydeCoUnderGround'
    'HydeCoUnderGroundViewpoint'
    'STFO'
    'aparosa_pz3dMinimap'
    'ProjectViewpointNearVegetation'
    'ViewpointForaging'
    'HydeCoBeavers'
    'SnowboundStartingSnow'
    'SnowboundWinter'
    'LiveWristwatch'
    'SPNCCDetails'
    'SPNCCDetailsHD'
    'PV-modmapbakefix'
    'ProjectViewpointKI5VehiclePartsFix'
    'ImmersiveSnowViewpoint'
    'ViewpointRightClick'
    'ProjectViewpointQOL'
    'ProjectViewpointQOLControllerSupport'
    'ViewpointLivingProps'
    'ImmersiveDriving'
    'HeliEvent'
    'pearshapedfemalebodyxl'
    'pearshapedfemalebodyxlfingers'
    'B42FRUsedCarsAnimAlpha'
    'AnimatedVehiclePartsFix'
    'ViewpointZombieFix'
    'FenceLungeCrashFix'
    'SmoothLandLoading'
)

function Stop-Here([string]$Text, [string]$Color = 'Red') {
    Write-Host ''
    Write-Host $Text -ForegroundColor $Color
    if (-not $NoPause) { Write-Host ''; Read-Host 'Press Enter to close' | Out-Null }
    exit $(if ($Color -eq 'Red') { 1 } else { 0 })
}

$utf8 = New-Object System.Text.UTF8Encoding($false)
$modsFolder = Join-Path $ZomboidFolder 'mods'
$list = Join-Path $modsFolder 'default.txt'

try {
    Write-Host 'Shorten Zomboid Menu Mods' -ForegroundColor Cyan
    if (Get-Process -Name 'ProjectZomboid*' -ErrorAction SilentlyContinue) {
        Stop-Here 'Project Zomboid is still running. Close it completely, then run this again. Nothing was changed.'
    }
    if (-not (Test-Path -LiteralPath $list)) {
        Stop-Here "Could not find your mod list here: $list`nStart the game once, close it, and try again. Nothing was changed."
    }

    if ($Undo) {
        $last = Get-ChildItem -LiteralPath $modsFolder -Filter 'default.txt.backup-*' | Sort-Object Name | Select-Object -Last 1
        if (-not $last) { Stop-Here 'There is no backup to put back. Nothing was changed.' }
        Copy-Item -LiteralPath $last.FullName -Destination $list -Force
        Stop-Here "Your old mod list is back (from $($last.Name))." 'Green'
    }

    $lines = [System.IO.File]::ReadAllText($list, $utf8) -split "`r?`n"
    $new = New-Object System.Collections.Generic.List[string]
    $kept = New-Object System.Collections.Generic.List[string]
    $removed = New-Object System.Collections.Generic.List[string]
    foreach ($line in $lines) {
        if ($line -match '^\s*mod\s*=\s*(.+?),?\s*$') {
            $id = $Matches[1].Trim().TrimStart('\')
            if ($Keep -ccontains $id) { $kept.Add($id); $new.Add($line) } else { $removed.Add($id) }
        } else { $new.Add($line) }
    }

    if ($kept.Count + $removed.Count -eq 0) { Stop-Here 'No mods are turned on in your main menu, so there is nothing to shorten. Nothing was changed.' 'Yellow' }
    foreach ($need in 'Viewpoint', 'ZombieBuddy', 'ViewpointZombieFix') {
        if (-not $kept.Contains($need)) { Write-Host "Note: '$need' is not turned on in your main menu. Turn it on in Mods if you play in Viewpoint." -ForegroundColor Yellow }
    }
    $old = Join-Path $modsFolder 'ServerFixes\42\media\lua\shared\SMA_Moves.lua'
    if (Test-Path -LiteralPath $old) { Write-Host "Note: delete this old file, it breaks the current Martial Arts mod:`n  $old" -ForegroundColor Yellow }
    if ($removed.Count -eq 0) { Stop-Here "Your list is already short ($($kept.Count) mods). Nothing was changed." 'Green' }

    $backup = Join-Path $modsFolder ('default.txt.backup-' + (Get-Date -Format 'yyyy-MM-dd_HHmmss'))
    Copy-Item -LiteralPath $list -Destination $backup
    [System.IO.File]::WriteAllText($list, ($new -join "`r`n"), $utf8)

    Write-Host ''
    Write-Host "Turned off $($removed.Count) mods, kept $($kept.Count)." -ForegroundColor Green
    Write-Host "Backup of your old list: $backup"
    Write-Host 'The server still loads all its own mods when you join.'
    Write-Host 'For singleplayer with your old mods, run this again with -Undo.'
    Stop-Here 'Done. You can start the game.' 'Green'
} catch {
    Stop-Here "Something went wrong: $($_.Exception.Message)"
}
