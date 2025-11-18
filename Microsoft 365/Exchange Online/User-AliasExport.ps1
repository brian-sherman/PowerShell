Connect-ExchangeOnlineShell

get-mailbox -identity *|
select-object Identity, EmailAddresses|
export-csv $PSScriptRoot\EmailAddresses.txt -NoTypeInformation