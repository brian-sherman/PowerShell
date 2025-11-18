Import-Module ActiveDirectory
Get-ADComputer -Filter 'enabled -eq "false"' `
-Properties Name,Operatingsystem |
Sort-Object -Property Name |
Select-Object -Property Name,Operatingsystem | Export-CSV -Path C:\ADComputers-Disabled.csv