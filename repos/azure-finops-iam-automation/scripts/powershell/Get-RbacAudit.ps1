<#
.SYNOPSIS
  Audits Azure RBAC role assignments across subscriptions and flags risky ones.
.DESCRIPTION
  Exports every role assignment to CSV and flags: Owner / User Access Administrator
  at subscription scope or above, and assignments made directly to users instead of groups.
  Requires the Az.Accounts and Az.Resources modules and an account with Reader.
.EXAMPLE
  ./Get-RbacAudit.ps1 -OutputPath ./reports/rbac-audit.csv
#>
[CmdletBinding()]
param(
    [string[]] $SubscriptionId,
    [string]   $OutputPath = "./reports/rbac-audit.csv"
)

$ErrorActionPreference = "Stop"
$privilegedRoles = @("Owner", "User Access Administrator")

if (-not (Get-AzContext)) { Connect-AzAccount | Out-Null }

$subscriptions = if ($SubscriptionId) {
    $SubscriptionId | ForEach-Object { Get-AzSubscription -SubscriptionId $_ }
} else {
    Get-AzSubscription
}

$rows = foreach ($sub in $subscriptions) {
    Set-AzContext -SubscriptionId $sub.Id | Out-Null
    foreach ($ra in Get-AzRoleAssignment) {
        $isBroadScope = $ra.Scope -match "^/subscriptions/[^/]+$" -or $ra.Scope -match "^/providers/Microsoft.Management"
        $flags = @()
        if ($privilegedRoles -contains $ra.RoleDefinitionName -and $isBroadScope) { $flags += "PrivilegedAtBroadScope" }
        if ($ra.ObjectType -eq "User") { $flags += "DirectUserAssignment" }

        [pscustomobject]@{
            Subscription = $sub.Name
            Scope        = $ra.Scope
            Role         = $ra.RoleDefinitionName
            PrincipalType = $ra.ObjectType
            Principal    = $ra.DisplayName
            Flags        = ($flags -join ";")
        }
    }
}

New-Item -ItemType Directory -Force -Path (Split-Path $OutputPath) | Out-Null
$rows | Export-Csv -Path $OutputPath -NoTypeInformation

$flagged = @($rows | Where-Object Flags)
Write-Host ("{0} assignments audited, {1} flagged. Report: {2}" -f @($rows).Count, $flagged.Count, $OutputPath)
$flagged | Format-Table Subscription, Role, Principal, Flags -AutoSize
