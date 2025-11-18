#CSV file picker module start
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
#CSV file picker module end

#Variable that holds CSV file location from file picker
$path = Get-FileName -initialDirectory "c:\" 

#Variable for License Assignment (Business Standard + EMS E5)
$license1 = "valeonetworks:EMSPREMIUM"
$license2 = "valeonetworks:O365_BUSINESS_PREMIUM"

#Variable for MFA state 
$st = New-Object -TypeName Microsoft.Online.Administration.StrongAuthenticationRequirement
$st.RelyingParty = "*"
$st.State = "Enabled"
$sta = @($st)

#CSV import command and mailbox creation loop
import-csv $path | foreach {
New-Msoluser -UserPrincipalName $_.UserPrincipalName -DisplayName $_.DisplayName -FirstName $_.FirstName -LastName $_.LastName -MobilePhone $_.MobilePhone -PhoneNumber $_.PhoneNumber -Password $_.Password -UsageLocation "us" | Set-MsolUserLicense -AddLicenses "$license1","$license2"
}

#Enables MFA for new Users
import-csv $path | Get-MSOLUser | Set-MsolUser -StrongAuthenticationRequirements $sta

#Result report on licenses assigned to imported users
import-csv $path | Get-MSOLUser | out-gridview