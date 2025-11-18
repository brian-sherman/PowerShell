# Brian Sherman, Student ID: 000723800

# Clean up console window 
Clear-Host

#Start of exception handling
try {

# Create finance OU 
New-ADOrganizationalUnit -Name finance -ProtectedFromAccidentalDeletion $False 

# Import finance users to a variable from CSV
$FinanceUsers = Import-CSV $PSScriptRoot\financePersonnel.csv

# Store finance OU path in a variable
$FinanceOU = "OU=finance,DC=ucertify,DC=com"

# Iterate each row of csv file and create a user out of the fields specified in the loop below 
foreach ($NewUser in $FinanceUsers)
{
$FirstName = $NewUser.First_Name
$LastName = $NewUser.Last_Name 
$DisplayName = $FirstName + " " + $LastName
$Name = $NewUser.samAccount
$PostalCode = $NewUser.PostalCode 
$OfficePhone = $NewUser.OfficePhone
$MobilePhone = $NewUser.MobilePhone

New-ADUser -GivenName $FirstName -Surname $LastName -Name $Name -DisplayName $DisplayName -PostalCode $PostalCode -MobilePhone $MobilePhone -OfficePhone $OfficePhone -Path $FinanceOU
}

# Import required powershell module to interact with SQL 
Import-Module -Name sqlps -DisableNameChecking -Force

# Variable for SQL Server instance path
$path = ".\UCERTIFY3"

# Extablish Connection to SQL Instance 
$srv = New-Object -TypeName Microsoft.SQLServer.Management.Smo.Server -ArgumentList $path

# Create new db named ClientDB 
$db = New-Object -TypeName Microsoft.SQLServer.Management.Smo.Database -ArgumentList $srv, ClientDB
$db.Create()

# Create table for Client_A_Contacts
Invoke-Sqlcmd -ServerInstance $path -Database ClientDB -InputFile $PSScriptRoot\Client_A_Contacts.sql

# Variables for table and database 
$table = 'dbo.Client_A_Contacts'
$db = 'ClientDB'

# Import data from csv and add to $table
Import-CSV $PSScriptRoot\NewClientData.csv |`
ForEach-Object {
Invoke-Sqlcmd -ServerInstance $path -Database $db -Query "insert into $table (first_name, last_name, city, county, zip, officePhone, mobilePhone) VALUES `
('$($_.first_name)','$($_.last_name)','$($_.city)','$($_.county)','$($_.zip)','$($_.officePhone)','$($_.mobilePhone)')"
               }
    }
# Error catch for system out of memory exception
catch [System.OutOfMemoryException]{
        Write-Host "A System out of memory exception has occurred."
                                   }