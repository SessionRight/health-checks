# Broker Service registration events
# Source: https://sessionright.com/blog/citrix-vda-unregistered
# License: MIT
# Read-only: reads the local Windows Application event log on a Delivery Controller.

Get-WinEvent -FilterHashtable @{ LogName='Application'; ProviderName='Citrix Broker Service';
  Id=1030,1033,1036,1039,1047,1050,1051 } -MaxEvents 50
