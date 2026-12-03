param(
    [Parameter(Mandatory = $true)][string]$TriggerTopic,
    [string]$Message = "PHEROMONE-OK",
    [string]$Base = "https://ntfy.sh"
)

$uri = "$Base/$TriggerTopic"
$code = & curl.exe -s -o NUL -w "%{http_code}" -H "Cache: yes" -d $Message $uri
if ($code -eq "200") {
    Write-Output "Published to $uri : $Message"
} else {
    Write-Output "Publish failed (HTTP $code) for $uri"
}
