# License Server settings and LAS compatibility
# Source: https://sessionright.com/blog/citrix-licensing-las-checklist
# License: MIT
# Read-only: reads licensing settings and calls Test-BrokerLicenseServer on a Delivery Controller. Replace ls01.corp.example with your License Server name.

# Same snap-in guard as Invoke-CitrixHealthCheck.ps1.
if (-not (Get-Command Get-BrokerMachine -ErrorAction SilentlyContinue)) {
  Add-PSSnapin Citrix.*.Admin.V*
}

Get-BrokerSite | Select LicenseServerName, LicenseServerPort, LicenseEdition, LicenseModel
Get-BrokerController | Select DNSName, ControllerVersion, LicensingServerState, LicensingGraceState
Test-BrokerLicenseServer -ComputerName ls01.corp.example -Port 27000 -CheckLasPE $true
Get-ConfigSite
