Clear-Host

Import-Module ActiveDirectory 

$MissingComputers = Import-CSV $PSScriptRoot\MissingComputers.csv

foreach ($Computer in $MissingComputers)
{
$Identity = $Computer.Computer

Get-ADComputer -Identity $Identity -Properties Name,DistinguishedName,LastLogonDate |
Export-CSV -Path $PSScriptRoot\Properties.csv -Append

}