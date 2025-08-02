# Connect to Microsoft Graph
Connect-MgGraph -Scopes "User.ReadWrite.All"

# Path to the CSV file
$csvPath = "C:\Users\alundstrom\OneDrive - Culinex\Documents\It Services\MappedUsersToOrgDataTest2.csv"

# Import the CSV file
$users = Import-Csv -Path $csvPath

# Loop through each user and update attributes
foreach ($user in $users) {
    try {
        # Prepare the update payload
        $updateParams = @{
            #Office      = $user.Location #<this does not work yet
            JobTitle    = $user.JobTitle
            Department  = $user.Department
        }

        # Update the user attributes
        Update-MgUser -UserId $user.UserPrincipalName -BodyParameter $updateParams

        Write-Host "Successfully updated user: $($user.UserPrincipalName)"
    }
    catch {
        Write-Host "Failed to update user: $($user.UserPrincipalName). Error: $_"
    }
}

# Disconnect from Microsoft Graph
Disconnect-MgGraph