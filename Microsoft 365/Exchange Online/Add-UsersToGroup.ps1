#Import Modules
Import-Module ExchangeOnlineManagement

$GroupName= Read-Host "Please enter the name of the group you'd like to add your users too"

# CSV file picker module start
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
# CSV file picker module end

# Variable that holds CSV file location from file picker
$Path = Get-FileName -initialDirectory "c:\"

$MsolUsers = Import-CSV -Path $Path

# User authenticates to EoS 
Connect-ExchangeOnline

foreach ($User in $MsolUsers)
{
$upn = $User.Email

Add-UnifiedGroupLinks –Identity $GroupName –LinkType Members –Links $upn
Write-Host $upn "added successfully"
}

#User disconnects from EOS
Disconnect-ExchangeOnline