# Import powershell modules needed 
Import-Module -Name AzureAD
Import-Module -Name MSOnline
Import-Module -Name ExchangeOnlineManagement

# User authenticates to Azure AD 
Connect-AzureAD

# Store name of app registration in a variable 
$appName = "IDAgent-BullPhishing"

# Get Tenant ID and output to log.txt
Get-AzureADTenantDetail | Out-File $PSScriptRoot\log.txt

# Create app and output info to log.txt
New-AzureADApplication -DisplayName $appName | Out-File $PSScriptRoot\log.txt -Append

# Store App ID in a variable for future use 
$appID = (Get-AzureADApplication -Filter "DisplayName eq '$appName'").ObjectID

# Configure Secret Key and output to log.txt
$startDate = Get-Date
$endDate = $startDate.AddYears(50)
$appSecret = New-AzureADApplicationPasswordCredential -ObjectId $appID -CustomKeyIdentifier $appName -StartDate $startDate -EndDate $endDate
$appSecret | Out-File $PSScriptRoot\log.txt -Append

# Configure Permissions 
$req = New-Object -TypeName "Microsoft.Open.AzureAD.Model.RequiredResourceAccess"
$acc1 = New-Object -TypeName "Microsoft.Open.AzureAD.Model.ResourceAccess" -ArgumentList "e1fe6dd8-ba31-4d61-89e7-88639da4683d","Scope"
$acc2 = New-Object -TypeName "Microsoft.Open.AzureAD.Model.ResourceAccess" -ArgumentList "5b567255-7703-4780-807c-7be8301ae99b","Role"
$acc3 = New-Object -TypeName "Microsoft.Open.AzureAD.Model.ResourceAccess" -ArgumentList "df021288-bdef-4463-88db-98f22de89214","Role"
$req.ResourceAccess = $acc1,$acc2,$acc3
$req.ResourceAppId = "00000003-0000-0000-c000-000000000000"
Set-AzureADApplication -ObjectId $appID -RequiredResourceAccess $req

# User authenticates to MsolService 
Connect-MsolService

# Get Default Domain and store in a variable
$DefaultDomain = (Get-MsolDomain | Where-Object {$_.IsDefault -eq $true})

# Generate list of all licensed users and store in a variable  
$MsolUsers = (Get-MsolUser -All | Where-Object {$_.isLicensed -eq $true})

# User authenticates to EoS 
Connect-ExchangeOnline

# Add IDAgent IPs to Connection Filter Allow list 
Set-HostedConnectionFilterPolicy "Default" -IPAllowList @{Add="168.245.13.192","3.17.161.215","18.223.13.154","3.18.16.105","3.18.67.92","3.17.244.221","3.18.32.205"}

# Create IDAgent Group 
New-UnifiedGroup -DisplayName "IDAgent" -Alias "IDAgent" -EmailAddresses ("IDAgent@" + $DefaultDomain.Name) -AccessType Private

# Iterate through each user and add to IDAgent group 
foreach ($User in $MsolUsers)
{
$upn = $User.UserPrincipalName

Add-UnifiedGroupLinks –Identity "IDAgent" –LinkType Members –Links $upn
Write-Host $upn "added successfully"
}

# Output results 
Get-UnifiedGroupLinks -Identity "IDAgent" -LinkType Members | FT DisplayName