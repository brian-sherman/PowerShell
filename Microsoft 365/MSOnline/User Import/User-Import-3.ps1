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

# Variable for License Assignment (Business Standard + EMS E5)
$License1 = "tenantname:EMSPREMIUM"
$License2 = "tenantname:O365_BUSINESS_PREMIUM"

# Store CSV as variable
$Users = Import-CSV -Path $Path

# Loop to create users 
foreach ($User in $Users)
{
$FirstName = $User.FirstName
$FirstInitial = $FirstName.Substring(0,1)
$LastName = $User.LastName 
$DisplayName = ($FirstName + " " + $LastName)
$Email = ($FirstInitial + $LastName + "@domain.com")
$Title = $User.Title
$Department = $User.Department
$Location = $User.Location
$OfficePhone = $User.OfficePhone
$Fax = $User.Fax
$MobilePhone = $User.MobilePhone
$StreetAddress = $User.StreetAddress
$City = $User.City
$State = $User.State
$Zip = $User.Zip
$Country = $User.Country
$Password = $User.Password  

New-Msoluser -UserPrincipalName $Email -DisplayName $DisplayName -FirstName $FirstName -LastName $LastName `
-Title $Title -Department $Department -Office $Location -PhoneNumber $OfficePhone -Fax $Fax -MobilePhone $MobilePhone `
-StreetAddress $StreetAddress -City $City -State $State -PostalCode $Zip -Country $Country `
-Password $Password -UsageLocation "us" -LicenseAssignment "$License1","$License2"

$NewUser = Get-MsolUser -UserPrincipalName $Email 

if ($Null -eq $NewUser) 
{
Write-Host $DisplayName "failed to import"
}
else 
{
Write-Host $DisplayName "was added successfully"
} 
}

#Result report on licenses assigned to imported users (Not working can't convert system.object to system.string)
#Get-MSOLUser -SearchString ($Users.FirstName + " " + $Users.LastName) | out-gridview