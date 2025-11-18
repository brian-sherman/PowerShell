Import-Module -Name ExchangeOnline

Connect-ExchangeOnline

Do {

$user_input=(Read-Host "Select from the following options:`r`n 1=Query a user to get their groups`r`n 2=Query a group to get it's users`r`n 3=Exit script");

switch ($user_input) {

    1 {
Clear-Host
$UserEmail= Read-Host "Please enter the user's email address"

$Mailbox = Get-Mailbox | Where-Object {$_.PrimarySmtpAddress -eq $UserEmail}

Get-UnifiedGroup | 
Where-Object { (Get-UnifiedGroupLinks $_.Alias -LinkType Members | 
ForEach-Object {$_.name}) -contains $mailbox.Alias} | 
Select-Object -Property Name |
Format-Table
break

      }
    2 {
Clear-Host
$GroupAddress= Read-Host "Please enter the group's email address"
Get-UnifiedGroupLinks -Identity $GroupAddress -LinkType Members | 
Select-Object -Property Name | 
Sort-Object -Property @{Expression = "Name"; Descending = $False} | 
Format-Table
break
      }
                }
    }
until ($user_input -eq 3)

Disconnect-ExchangeOnline