$ErrorActionPreference='Stop'
$dest=Join-Path $env:LOCALAPPDATA 'SKYNZ\LocalAIHub\0.1'
$null=New-Item -ItemType Directory -Force -Path $dest
foreach($f in @('START SKYNZ.cmd','Hub.ps1','index.html','SKYNZ-START.ico','README.txt')){
 Copy-Item -LiteralPath (Join-Path (Get-Location) $f) -Destination $dest -Force
}
$link=Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) 'SKYNZ Local AI Hub.lnk'
$shell=New-Object -ComObject WScript.Shell
$shortcut=$shell.CreateShortcut($link)
$shortcut.TargetPath=Join-Path $dest 'START SKYNZ.cmd'
$shortcut.WorkingDirectory=$dest
$shortcut.IconLocation=(Join-Path $dest 'SKYNZ-START.ico')+',0'
$shortcut.Description='Start SKYNZ Local AI Hub'
$shortcut.Save()
if(!(Test-Path -LiteralPath $link)){throw 'Shortcut could not be created'}
Start-Process -FilePath $link
