Clear-Host

$Domain = Read-Host "Please enter the domain"

Import-Module -Name ExchangeOnlineManagement

New-DkimSigningConfig -DomainName $Domain -Enabled $true

Connect-ExchangeOnline

Write-Host "CNAME Record 1"
Write-Host "Hostname: selector1._domainkey"
Get-DkimSigningConfig -Identity $Domain | Format-List Selector1CNAME
Write-Host "TTL: 3600"
Write-Host "CNAME Record 2"
Write-Host "Hostname: selector2._domainkey"
Get-DkimSigningConfig -Identity $Domain | Format-List Selector2CNAME
Write-Host "TTL: 3600"

Read-Host -Prompt "Create CNAME records using values above, then press any key to continue"

$Enabled = Get-DkimSigningConfig -Identity $Domain

while($Enabled -eq $false)
{
Set-DkimSigningConfig -Identity $Domain -Enabled $true
Start-Sleep -s 60
$Enabled = Get-DkimSigningConfig -Identity $Domain
}

Disconnect-ExchangeOnline -Confirm:$false -InformationAction Ignore -ErrorAction SilentlyContinue
