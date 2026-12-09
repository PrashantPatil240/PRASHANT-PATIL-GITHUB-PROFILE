<#
.SYNOPSIS
  Month-to-date cost per Resource Group for a subscription, with budget status.
.DESCRIPTION
  Uses Az.Billing usage details. Pass a budget per Resource Group via -Budgets
  (hashtable of name = amount) and anything over -WarnAt (default 80%) is flagged.
.EXAMPLE
  ./Get-ResourceGroupCost.ps1 -Budgets @{ "rg-sales-dev" = 50; "rg-ads-dev" = 30 }
#>
[CmdletBinding()]
param(
    [string]    $SubscriptionId,
    [hashtable] $Budgets = @{},
    [int]       $WarnAt = 80
)

$ErrorActionPreference = "Stop"

if (-not (Get-AzContext)) { Connect-AzAccount | Out-Null }
if ($SubscriptionId) { Set-AzContext -SubscriptionId $SubscriptionId | Out-Null }

$start = (Get-Date -Day 1).Date
$end   = Get-Date

$usage = Get-AzConsumptionUsageDetail -StartDate $start -EndDate $end -Expand MeterDetails

$byRg = $usage |
    Group-Object { ($_.InstanceId -split "/")[4] } |
    ForEach-Object {
        $cost = ($_.Group | Measure-Object -Property PretaxCost -Sum).Sum
        $budget = $Budgets[$_.Name]
        $pct = if ($budget) { [math]::Round(100 * $cost / $budget, 1) } else { $null }
        [pscustomobject]@{
            ResourceGroup = $_.Name
            CostToDate    = [math]::Round($cost, 2)
            Budget        = $budget
            PercentUsed   = $pct
            Status        = if ($null -eq $pct) { "NoBudget" } elseif ($pct -ge 100) { "OverBudget" } elseif ($pct -ge $WarnAt) { "Warning" } else { "OK" }
        }
    } | Sort-Object CostToDate -Descending

$byRg | Format-Table -AutoSize
if ($byRg | Where-Object Status -eq "OverBudget") { exit 2 }
