$DaysInactive = 180
$TrueInactiveDate = (Get-Date).Adddays(-($DaysInactive))
Import-Module ActiveDirectory
Get-ADUser -Filter { LastLogonDate -lt $TrueInactiveDate -and Enabled -eq $true } -Properties LastLogonDate | 
Select-Object @{ Name="Username"; Expression={$_.SamAccountName} }, Name, LastLogonDate, DistinguishedName | 
Sort-Object -Property Name |
Export-Csv C:\ADUsers-Inactive-180-Days.csv