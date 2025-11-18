
Connect-MsolService

$Users = Get-MsolUser

foreach ($User in $Users)
{
$UPN = $User.UserPrincipalName
Set-MsolUser -UserPrincipalName $UPN -MobilePhone ""
}

