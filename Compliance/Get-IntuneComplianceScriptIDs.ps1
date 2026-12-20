<#
.SYNOPSIS
    Retrieves Intune custom compliance script IDs.

.DESCRIPTION
    Retrieves custom compliance script names, IDs and
    filenames using Microsoft Graph.

.NOTES
    Author: ITST Labs
    Version: 1.1
    Category: Compliance
    API Version: Beta
    Access: Read-only

    PREREQUISITES

    Install module (one-time installation):
    Install-Module Microsoft.Graph.Authentication -Scope CurrentUser -Force

    Import module:
    Import-Module Microsoft.Graph.Authentication

    Required delegated permission:
    DeviceManagementScripts.Read.All

    Admin consent required.

    Authentication is handled within the script.

.EXAMPLE
    .\Get-IntuneComplianceScriptIDs.ps1
#>

# Step 1 - Connect to Microsoft Graph
Connect-MgGraph -Scopes "DeviceManagementScripts.Read.All"

# Step 2 - Verify Graph connection
Get-MgContext | Format-List Account, TenantId, Scopes

# Step 3 - Retrieve custom compliance scripts
$Scripts = (Invoke-MgGraphRequest -Method GET -Uri "https://graph.microsoft.com/beta/deviceManagement/deviceComplianceScripts" -OutputType PSObject).value

# Step 4 - Display results
$Scripts | Format-Table displayName, id, fileName -AutoSize

# Step 5 - Disconnect from Graph
Disconnect-MgGraph
