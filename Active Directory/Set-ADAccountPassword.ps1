$User = Read-Host "Enter Username: "
$NewPassword = Read-Host "Enter New Password: " -AsSecureString

Set-ADAccountPassword -UserPrin $User -Reset -NewPassword $NewPassword