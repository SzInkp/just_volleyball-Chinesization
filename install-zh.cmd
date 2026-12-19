@echo off
setlocal
set "JVROOT=%~dp0"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Set-Location -LiteralPath $env:JVROOT; if(!(Test-Path volleyball.exe) -or !(Test-Path zh.gd) -or !(Test-Path zh.txt)){throw 'Extract all files next to volleyball.exe first.'}; $file=Join-Path $env:JVROOT 'override.cfg'; $q=[char]34; $entry='VolleyZH='+$q+'*'+$env:JVROOT.Replace('\','/')+'zh.gd'+$q; if(Test-Path -LiteralPath $file){if(([IO.File]::ReadAllText($file)).Trim() -eq ('[autoload]'+[char]10+$entry)){Write-Host 'Already installed.';exit 0};throw 'Existing override.cfg detected. No changes made.'}; [IO.File]::WriteAllLines($file,[string[]]@('[autoload]',$entry),[Text.UTF8Encoding]::new($false)); Write-Host 'Installed. Launch the game from Steam.'"
pause
