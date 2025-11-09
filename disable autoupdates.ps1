Stop-Service -Name wuauserv -Force

Set-Service -Name wuauserv -StartType Disabled

New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" -Name "NoAutoUpdate" -PropertyType DWORD -Value 1 -Force
