$svc_name = "Spooler"
Set-Service $svc_name -StartupType  Automatic
get-service | Where-Object {$_.Name -eq $svc_name} |  Start-Service