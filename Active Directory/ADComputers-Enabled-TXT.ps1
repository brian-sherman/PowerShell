Import-Module ActiveDirectory
Get-ADComputer -Filter 'enabled -eq "true"' `
-Properties Name,Operatingsystem |
Sort-Object -Property Name |
Select-Object -Property Name,Operatingsystem | Out-File -FilePath C:\ADComputers-Enabled.txt