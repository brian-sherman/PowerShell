Import-Module ActiveDirectory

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

$Path = Get-FileName -initialDirectory $PSScriptRoot

$Users = Import-CSV -Path $Path

$Users | ForEach-Object 
{
$UPN = $_.FirstName.Substring(0,1) + $_.LastName + "@" + $_.DomainShortName + "." + $_.TLD
$OU = $_.OU
$ShortName = $_.DomainShortName
$TLD = $_.TLD
$DisplayName = ($_.FirstName + " " + $_.LastName)

New-ADUser `
    -Name $DisplayName `
    -GivenName $_.FirstName `
    -Surname $_.LastName `
    -SamAccountName $_.FirstName.Substring(0,1) + $_.LastName `
    -UserPrincipalName $UPN
    -DisplayName $DisplayName `
    -AccountPassword $(ConvertTo-SecureString $_.Password -AsPlainText -Force)
    -Enabled $True
    -ChangePasswordAtLogon $True
    -path "OU=$OU,DC=$Shortname,DC=$TLD"

$NewUser = Get-ADUser -UserPrincipalName $UPN

if ($Null -eq $NewUser) 
{
Write-Host $DisplayName "failed to import"
}
else 
{
Write-Host $DisplayName "was added successfully"
} 
}