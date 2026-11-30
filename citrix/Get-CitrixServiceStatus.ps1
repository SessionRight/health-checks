# CVAD service status by Delivery Controller
# Source: https://sessionright.com/blog/citrix-health-check-checklist
# License: MIT
# Read-only: queries FMA service status on each CVAD Delivery Controller.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

$cmds = 'Get-BrokerServiceStatus','Get-ConfigServiceStatus','Get-LogServiceStatus',
        'Get-MonitorServiceStatus','Get-HypServiceStatus','Get-ProvServiceStatus',
        'Get-AcctServiceStatus','Get-AdminServiceStatus'
foreach ($ddc in (Get-BrokerController).DNSName) {
  foreach ($c in $cmds) {
    $s = & $c -AdminAddress $ddc
    if ($s.ServiceStatus -ne 'OK') { '{0}  {1}: {2}' -f $ddc, $c, $s.ServiceStatus }
  }
}
