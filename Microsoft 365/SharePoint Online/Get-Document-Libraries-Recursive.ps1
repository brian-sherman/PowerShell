$AdminURL = "https://domain-admin.sharepoint.com/"
$Username = "admin@domain.com" 
$Password = "password" 
$Cred = New-Object -TypeName System.Management.Automation.PSCredential -argumentlist $Username, $(convertto-securestring $Password -asplaintext -force) 
$ExportPath = "$PSScriptRoot\list.csv"


Import-Module PNP.PowerShell
Connect-PnPOnline -Url $AdminUrl -Credentials $Cred
$Export = New-Object System.Collections.Generic.List[object]
$Sites = Get-PnPTenantSite
$SitesCount = $Sites.Count
$i = 1
foreach ($Site in $Sites)
{
  Write-Host "($i / $SitesCount) Processing site $($Site.Url)"
   Disconnect-PnPOnline
    Connect-PnPOnline -Url $Site.Url -Credentials $Cred
    $Site = Get-PnPSite
    
    #get the information of the list
    Get-PnPList | ForEach-Object { 
        $NewExport = New-Object PSObject -Property @{
            Title = $_.Title
            Id = $_.ID
            DefaultViewUrl =   $_.DefaultViewUrl
            ItemCount = $_.ItemCount
            ParentWebUrl = $_.ParentWebUrl
        }
        $Export.Add($NewExport)
    }
   $i++

  $Subsites = Get-PnPSubWeb -recurse 
  $SubsitesCount = $Subsites.Count
  $isub = 1
  foreach ($Subsite in $Subsites)
  {
    Write-Host "($isub / $SubsitesCount) Processing subsite $($Subsite.Url)"
    Disconnect-PnPOnline
    Connect-PnPOnline -Url $Subsite.Url -Credentials $Cred
    $Subsite = Get-PnPSite
    
    #get the information of the list
    Get-PnPList | ForEach-Object { 
        $NewExport = New-Object PSObject -Property @{
            Title = $_.Title
            Id = $_.ID
            DefaultViewUrl =   $_.DefaultViewUrl
            ItemCount = $_.ItemCount
            ParentWebUrl = $_.ParentWebUrl
        }
        $Export.Add($NewExport)

    }

    $isub++
    
  }
}
#endregion
$Export | Export-Csv -Path $ExportPath -Delimiter "," -NoTypeInformation 