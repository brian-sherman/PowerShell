$GroupUsers = Get-ADGroupMember -Identity "Group Name" -Recursive 

Add-ADGroupMember -Identity "Group Name" -Members $GroupUsers