param([switch]$Restore)
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$fb = Join-Path $PSScriptRoot 'platform-tools\fastboot.exe'
$img = Join-Path $PSScriptRoot 'boot_b.original.img'
$expected = '59ff3cba5cef3e4da4f9a99bb3b04e83c7eb7d937eac4534002da198bdd3ee32'
function Check-Backup {
    if ((Get-Item -LiteralPath $img).Length -ne 201326592 -or (Get-FileHash -LiteralPath $img -Algorithm SHA256).Hash -ne $expected) { throw 'Wrong or damaged backup. Stop.' }
    Write-Host "Original boot_b backup verified. SHA256 $expected"
}
function Run-Fastboot([string[]]$Arguments) {
    $ErrorActionPreference = 'Continue'
    $lines = & $fb @Arguments 2>&1
    $code = $LASTEXITCODE
    $result = ($lines | Out-String)
    Write-Host $result
    if ($code -ne 0 -or $result -match '(?i)FAILED|error:') { throw 'Fastboot command failed. Stop.' }
    return $result
}
function Check-Phone {
    $devices = Run-Fastboot -Arguments @('devices')
    if ($devices.Trim() -notmatch '^[a-zA-Z0-9._-]+\s+fastboot$') { throw 'Connect exactly one phone in bootloader FASTBOOT mode. Check Windows drivers.' }
    foreach ($pair in @('product=alioth','current-slot=b')) {
        $key,$value = $pair.Split('=')
        $answer = Run-Fastboot -Arguments @('getvar',$key)
        if ($answer -notmatch "(?im)^\s*(?:\(bootloader\)\s*)?${key}:\s*$value\s*$") { throw "Cannot confirm $pair. Stop and get help." }
    }
}
Check-Backup
if (!(Test-Path -LiteralPath $fb)) { throw 'Extract the entire ZIP first.' }
if (!$Restore) {
    Write-Host 'Backup OK. To test USB detection, connect the POCO in FASTBOOT mode.'
    if ((Read-Host 'Type TEST to check the phone without writing anything, or press Enter to finish') -eq 'TEST') {
        Check-Phone
        Write-Host 'Device and slot confirmed. Hold Power to restart.'
    }
    exit 0
}
Check-Phone
Write-Host 'Only for a kernel bootloop on this exact installation, incremental 1794471770. No intervening OTA or ROM change.'
if ((Read-Host 'Type RESTORE boot_b to overwrite only boot_b') -cne 'RESTORE boot_b') { throw 'Cancelled.' }
Check-Backup
Check-Phone
$log = Run-Fastboot -Arguments @('flash','boot_b',$img)
if ($log -notmatch 'OKAY') { throw 'Write unconfirmed. Stay in FASTBOOT.' }
Write-Host 'Fastboot reported success. Hold Power to restart.'
