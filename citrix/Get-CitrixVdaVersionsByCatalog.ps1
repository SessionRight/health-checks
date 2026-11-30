# VDA versions and registration after a catalog upgrade
# Source: https://sessionright.com/blog/citrix-vda-upgrade
# License: MIT
# Read-only: reads catalog machines with Get-BrokerMachineV2 (2511 or later). Replace Win11-Prod with your catalog name.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

$p = 'MachineName','AgentVersion','PowerState','RegistrationState','LastDeregistrationReason'
$m = Get-BrokerMachineV2 -CatalogName 'Win11-Prod' -MaxRecordCount 10000 -Property $p

## Expect one AgentVersion across the catalog
$m | Group-Object AgentVersion | Select-Object Count, Name

## Powered-on machines that did not register, and why
$m | Where-Object { $_.RegistrationState -ne 'Registered' -and $_.PowerState -ne 'Off' } |
     Select-Object MachineName, AgentVersion, RegistrationState, LastDeregistrationReason
