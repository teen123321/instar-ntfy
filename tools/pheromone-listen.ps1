param(
    [Parameter(Mandatory = $true)][string]$ReplyTopic,
    [int]$Seconds = 120,
    [string]$Base = "https://ntfy.sh"
)

$uri = "$Base/$ReplyTopic/json?since=10m"
& curl.exe -sN --max-time $Seconds $uri | ForEach-Object {
    if ($_ -and $_.Trim()) {
        try {
            $o = $_ | ConvertFrom-Json
            if ($o.event -eq 'message' -and $o.message) { Write-Output $o.message }
        } catch { }
    }
}
