Connect-ExchangeOnlineShell

Do {
$input=(Read-Host "Select from the following options: 1=Query a User to get their Groups, 2=Query a group to get it's users, 3=Exit Script");

switch ($input) {

    1 {
$UserEmail= Read-Host "Please enter the user's email address"

$Mailbox = Get-Mailbox | Where {$_.PrimarySmtpAddress -eq $UserEmail}

Get-UnifiedGroup | where { (Get-UnifiedGroupLinks $_.Alias -LinkType Members | foreach {$_.name}) -contains $mailbox.Alias} | Write-Output

      }
    2 {
$GroupAddress= Read-Host "Please enter the groups email address"
Get-UnifiedGroupLinks -Identity $GroupAddress -LinkType Members | Sort-Object -Property @{Expression = "Name"; Descending = $False} | Select-Object -Property Name | Write-Output
      }
                }
    }
until ($input -eq 3)
    