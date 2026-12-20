<#
.SYNOPSIS
    Retrieve Intune custom compliance script IDs using Graph

.PREREQUISITES

    1. Install Microsoft Graph Authentication module
       (one-time installation):

       Install-Module Microsoft.Graph.Authentication -Scope CurrentUser -Force

    2. Import the module:

       Import-Module Microsoft.Graph.Authentication

    3. Connect to Microsoft Graph:

       Connect-MgGraph -Scopes "DeviceManagementScripts.Read.All"

    4. Verify Graph connection:

       Get-MgContext | Format-List Account, TenantId, Scopes

.PERMISSIONS
    API: Microsoft Graph
    Type: Delegated
    Permission: DeviceManagementScripts.Read.All
    Admin consent: Required

.EXAMPLE
    .\Get-IntuneComplianceScriptIDs.ps1

.NOTES
    Author: ITST Labs
    Version: 1.0
    Category: Compliance
    API Version: Beta
    Access: Read-only
#>
