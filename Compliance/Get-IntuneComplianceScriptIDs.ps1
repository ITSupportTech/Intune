Connect-MgGraph -Scopes "DeviceManagementScripts.Read.All"

Get-MgContext | Format-List Account, TenantId, Scopes

$Scripts = (Invoke-MgGraphRequest -Method GET -Uri "https://graph.microsoft.com/beta/deviceManagement/deviceComplianceScripts" -OutputType PSObject).value

$Scripts | Format-Table displayName, id, fileName -AutoSize
