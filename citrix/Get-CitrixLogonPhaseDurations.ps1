# Logon phase timestamps from the on-premises Monitor Service
# Source: https://sessionright.com/blog/citrix-logon-slow
# License: MIT
# Read-only: sends an HTTP GET to the on-premises Monitor Service with Windows credentials. Replace ddc01.example.local with your Controller.

$base = 'https://ddc01.example.local/Citrix/Monitor/OData/v4/Data'
$from = (Get-Date).ToUniversalTime().AddDays(-1).ToString('yyyy-MM-ddTHH:mm:ss.fffZ')
$q = "Connections?`$filter=LogOnStartDate ge $from and IsReconnect eq false" +
     "&`$select=SessionKey,BrokeringDuration,GpoStartDate,GpoEndDate,ProfileLoadStartDate,ProfileLoadEndDate,InteractiveStartDate,InteractiveEndDate"
(Invoke-RestMethod -Uri "$base/$q" -UseDefaultCredentials -Headers @{ Accept = 'application/json' }).value
