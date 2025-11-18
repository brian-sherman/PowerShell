# Import Module 
Import-Module -Name MSOnline 

# Connect to MsolService
Connect-MsolService

# File picker
Function Get-FileName($initialDirectory)
{  
 [System.Reflection.Assembly]::LoadWithPartialName("System.windows.forms") |
 Out-Null

 $OpenFileDialog = New-Object System.Windows.Forms.OpenFileDialog
 $OpenFileDialog.initialDirectory = $initialDirectory
 $OpenFileDialog.filter = "All files (*.*)| *.*"
 $OpenFileDialog.ShowDialog() | Out-Null
 $OpenFileDialog.filename
} 
# File picker end

# Variable that holds CSV file location from file picker
$Path = Get-FileName -initialDirectory "c:\Users\user\Desktop" 

# Store CSV as variable
$Users = Import-CSV -Path $Path

# Loop to set GAL entry for mobile phone number
foreach ($User in $Users)
{

$Email = $User.UPN
$Mobile = $User.MobilePhone

Set-MsolUser -UserPrincipalName $Email -PhoneNumber $Mobile

}
