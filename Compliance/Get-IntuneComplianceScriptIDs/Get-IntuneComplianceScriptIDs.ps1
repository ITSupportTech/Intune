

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
