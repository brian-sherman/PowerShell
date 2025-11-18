#Connect-MsolService

# Variables
$MSUsers = Get-MsolUser -Department "Department 1"
$PSUsers = Get-MsolUser -Department "Department 2"
$Department = "Consolidated Department" 

# Loop to set GAL entry for MS Users
foreach ($User in $MSUsers)
{

Write-Host $User.UserPrincipalName
#Set-MsolUser -UserPrincipalName $User.UserPrincipalName -Department $Department

}

# Loop to set GAL entry for PS Users
foreach ($User in $PSUsers)
{

Write-Host $User.UserPrincipalName
#Set-MsolUser -UserPrincipalName $User.UserPrincipalName -Department $Department

}

