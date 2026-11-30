# Machines that failed to start or are stuck on boot
# Source: https://sessionright.com/blog/citrix-logon-slow
# License: MIT
# Read-only: reads machine fault states from the Broker.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

Get-BrokerMachine -FaultState FailedToStart
Get-BrokerMachine -FaultState StuckOnBoot
