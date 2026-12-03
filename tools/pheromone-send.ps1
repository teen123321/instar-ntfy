param(
    [Parameter(Mandatory = $true)][string]$TriggerTopic,
    [string]$Message = "PHEROMONE-OK",
    [string]$Base = "https://ntfy.sh"
)

$uri = "$Base/$TriggerTopic"
Invoke-RestMethod -Method Post -Uri $uri -Headers @{ "Cache" = "yes" } -Body $Message | Out-Null
Write-Output "Published to $uri : $Message"
