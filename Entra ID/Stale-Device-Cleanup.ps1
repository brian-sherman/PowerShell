Import-Module -Name AzureAd
Connect-AzureAD
$date = (Get-Date).AddDays(-90)
$jointype = "Workplace"
Get-AzureADDevice -All:$true | 
Where-Object {($_.ApproximateLastLogonTimeStamp -le $date) -and ($_.DeviceTrustType -eq $jointype) } | Format-Table
Remove-AzureADDevice