#Variables for processing
$AdminURL = "https://domain-admin.sharepoint.com/"
$Username = "admin@domain.com" 
$Password = "password" 
$Cred = New-Object -TypeName System.Management.Automation.PSCredential -argumentlist $Username, $(convertto-securestring $Password -asplaintext -force) 


#Connect to SharePoint Online
Connect-SPOService -Url $AdminUrl -Credential $Cred
 
$Sites = Get-SPOSite -Limit ALL
 
Foreach ($Site in $Sites)
{
    Write-host "Adding Site Collection Admin for:"$Site.URL
    Set-SPOUser -site $Site -LoginName $Username -IsSiteCollectionAdmin $True
}