# Unregistered VDAs and deregistration reasons
# Source: https://sessionright.com/blog/citrix-vda-unregistered
# License: MIT
# Read-only: reads VDA registration, power state and deregistration reasons from the Broker.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

$u = Get-BrokerMachine -RegistrationState Unregistered -MaxRecordCount 10000 |
     Where-Object { $_.PowerState -ne 'Off' }

$u | Select-Object MachineName, CatalogName, DesktopGroupName, PowerState,
     InMaintenanceMode, FaultState, LastDeregistrationReason,
     LastDeregistrationTime, AgentVersion |
     Sort-Object LastDeregistrationTime -Descending | Format-Table -AutoSize

## One machine or a pattern?
$u | Group-Object LastDeregistrationReason | Sort-Object Count -Descending |
     Select-Object Count, Name
