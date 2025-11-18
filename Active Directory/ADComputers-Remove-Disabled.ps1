Import-Module ActiveDirectory
Get-ADComputer -Filter 'enabled -eq "false"' ` | Remove-ADComputer