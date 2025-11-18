# User authenticates to MsolService 
Connect-MsolService

# Store default domain in CSV file 
Get-MsolDomain | Where-Object {$_.IsDefault -eq $true} | Export-CSV $PSScriptRoot\Domain.csv

# Generate list of all licensed users and save as csv in the folder the script is run from 
Get-MsolUser -All | where {$_.isLicensed -eq $true} | Export-CSV $PSScriptRoot\MsolUsers.csv

# User authenticates to EoS 
Connect-ExchangeOnlineShell

# Add IDAgent IPs to Connection Filter Allow list 
Set-HostedConnectionFilterPolicy "Default" -IPAllowList @{Add="168.245.13.192","3.17.161.215","18.223.13.154","3.18.16.105","3.18.67.92","3.17.244.221","3.18.32.205"}

# Import CSV with default domain 
$DefaultDomain = Import-CSV $PSScriptRoot\Domain.csv

# Grab default domain and store in variable
foreach ($Name in $DefaultDomain)
{
$Domain = $Name.Name
Write-Host ("Default Domain = " + $Domain)
}

# Create IDAgent Group 
New-UnifiedGroup -DisplayName "IDAgent" -Alias "IDAgent" -EmailAddresses ("IDAgent@" + $Domain) -AccessType Private

# Import Users generated fom MsolService
$UserList = Import-CSV $PSScriptRoot\MsolUsers.csv

# Iterate through each user and add to IDAgent group 
foreach ($User in $UserList)
{
$upn = $User.UserPrincipalName

Add-UnifiedGroupLinks –Identity "IDAgent" –LinkType Members –Links $upn
Write-Host $upn "added successfully"
}

# Output results 
Get-UnifiedGroupLinks -Identity "IDAgent" -LinkType Members | FT DisplayName