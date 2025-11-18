Import-Module -Name ExchangeOnlineShell 
Import-Module -Name MSOnline

Connect-MsolService

$MsolUsers = (Get-MsolUser -All | Where-Object {$_.isLicensed -eq $true})

Connect-ExchangeOnlineShell

foreach ($User in $MsolUsers)
{
$FirstName = $User.FirstName
$LastName = $User.LastName

Set-Mailbox -EmailAddresses @{add="$FirstName.$LastName@domain.com"}
}