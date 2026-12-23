# Create IT User - Priya Sharma
Connect-MgGraph -Scopes "User.ReadWrite.All","Group.ReadWrite.All"

$User = Get-MgUser -Filter "displayName eq 'Priya Sharma'"
$User | Select-Object DisplayName, UserPrincipalName, JobTitle, Department

$Group = Get-MgGroup -Filter "displayName eq 'IT-Users'"
New-MgGroupMember -GroupId $Group.Id -DirectoryObjectId $User.Id

Write-Host "User added to IT-Users group successfully"