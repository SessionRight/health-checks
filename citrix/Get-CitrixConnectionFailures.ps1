# Connection failures by machine and reason
# Source: https://sessionright.com/blog/citrix-logon-slow
# License: MIT
# Read-only: reads the Broker connection log for the last 24 hours.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

$when = [DateTime]::Now - [TimeSpan]::FromHours(24)
Get-BrokerConnectionLog -Filter {BrokeringTime -gt $when} -MaxRecordCount 10000 |
  Where-Object { $_.ConnectionFailureReason -and $_.ConnectionFailureReason -ne 'None' } |
  Group-Object MachineDNSName, ConnectionFailureReason | Sort-Object Count -Descending
