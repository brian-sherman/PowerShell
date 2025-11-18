Import-Module ActiveDirectory
Get-ADUser -Filter 'enabled -eq "false"' |
Set-ADAccountExpiration -TimeSpan 365.0:0 ;
Get-ADUser -Filter 'enabled -eq "false"' |
Select-Object name,@{Name="AccountExpires";Expression={[datetime]::FromFileTime($_.properties."AccountExpires")}} | 
Sort-Object -Property Name |
Export-Csv C:\ADUsers-Expiration.csv