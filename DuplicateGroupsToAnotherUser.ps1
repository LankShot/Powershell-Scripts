$UserMappings = Import-Csv -Path "C:\Users\alundstrom\OneDrive - Culinex\Documents\It Services\Kamran Migration\KamranToExternalContactTest.csv"

Connect-MgGraph -Scopes "User.Read.All", "Mail.Read", "Directory.AccessAsUser.All", "Directory.ReadWrite.All"
Import-Module Microsoft.Graph.Groups
Import-Module Microsoft.Graph.Users

foreach ($Mapping in $UserMappings) {
        $SourceUser = $Mapping.SourceUser
        $TargetUser = $Mapping.TargetUser

        $TUserID = Get-MgUser -Filter "Mail eq '$TargetUser'"

        $SUserID = Get-MgUser -Filter "Mail eq '$SourceUser'"

        $params = @{
        "@odata.id" = "https://graph.microsoft.com/v1.0/directoryObjects/$TUserID.Id"
        }

        Write-Host "Processing: Copying groups from $($SourceUser) to $($TargetUser)"

        [array]$SourceGroups = Get-MgUserMemberOf -UserId $SUserID.Id -All

        # Loop through each group and add the target user
        foreach ($Group in $SourceGroups) {
            try {
                $GroupId = $Group.Id
                New-MgGroupMemberByRef -GroupId $GroupId -BodyParameter $params
                ##Add-MgGroupMember -GroupId  -DirectoryObjectId (Get-MgUser -UserId $TargetUser).Id
                Write-Host "Added $TargetUser to group $GroupId"
            } catch {
                Write-Host "Failed to add $TargetUser to group $($Group.Id): $_"
            }
        }
    }

    Disconnect-MgGraph