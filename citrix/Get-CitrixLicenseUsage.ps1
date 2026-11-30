# Site license usage and sessions by delivery group
# Source: https://sessionright.com/blog/citrix-license-renewal-options
# License: MIT
# Read-only: reads site licensing figures and Broker sessions.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

Get-BrokerSite | Select-Object LicenseEdition, LicenseModel, LicensedSessionsActive, PeakConcurrentLicenseUsers, PeakConcurrentLicensedDevices, TotalUniqueLicenseUsers
Get-BrokerSession -MaxRecordCount 100000 | Group-Object DesktopGroupName, SessionState | Select-Object Count, Name
