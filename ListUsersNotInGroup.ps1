# Connect to Microsoft Graph
Connect-MgGraph -Scopes "User.Read.All", "Group.Read.All"

# Define the Security Group ID
$groupId = "COMPANYWIDE"

# Get all members of the specified security group
$groupMembers = Get-MgGroupMember -GroupId $groupId -All -ConsistencyLevel eventual | Where-Object {$_.ODataType -eq "#microsoft.graph.user"}

# Extract User IDs from the group members
$groupMemberIds = $groupMembers.Id

# Get all users in the tenant
$allUsers = Get-MgUser -All -ConsistencyLevel eventual

# Filter users who are NOT in the security group
$usersNotInGroup = $allUsers | Where-Object { $groupMemberIds -notcontains $_.Id }

# Output the results
$usersNotInGroup | Select-Object DisplayName, UserPrincipalName

Disconnect-MgGraph