# Licensing grace state and peak usage
# Source: https://sessionright.com/blog/citrix-licensing-las-checklist
# License: MIT
# Read-only: reads on-premises site and Controller licensing state.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

Get-BrokerSite | Select LicensingGracePeriodActive, LicensingOutOfBoxGracePeriodActive,
  LicensingGraceHoursLeft, PeakConcurrentLicenseUsers, TotalUniqueLicenseUsers, LicensesWithExpiredSwm
Get-BrokerController | Where-Object { $_.LicensingServerState -ne 'LasConnectionOK' } |
  Select DNSName, LicensingServerState, LicensingGraceState
