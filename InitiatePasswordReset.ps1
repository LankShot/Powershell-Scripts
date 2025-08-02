$UserMappings = Import-Csv -Path "C:\Users\alundstrom\OneDrive - Culinex\Documents\It Services\location_types_report.csv"

Connect-MgGraph -Scopes "User.ReadWrite.All", "Directory.ReadWrite.All", "Directory.AccessAsUser.All"

Import-Module Microsoft.Graph.Users

foreach ($Mapping in $UserMappings) {
        $SourceUser = $Mapping.Location

        $userId = $SourceUser

        $PasswordProfile = @{
	        ForceChangePasswordNextSignIn = $true
        }

        Update-MgUser -UserId $userId -PasswordProfile $PasswordProfile
        $null = Revoke-MgUserSignInSession -UserId $userId
}

Disconnect-MgGraph