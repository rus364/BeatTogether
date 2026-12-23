# Read only public metadata, without cookies, redirects or game credentials.
$ErrorActionPreference = 'Stop'
$handler = [System.Net.Http.HttpClientHandler]::new()
$handler.UseCookies = $false
$handler.AllowAutoRedirect = $false
$client = [System.Net.Http.HttpClient]::new($handler)
try {
    $client.Timeout = [TimeSpan]::FromSeconds(8)
    $client.MaxResponseContentBufferSize = 262144
    $data = $client.GetStringAsync('http://master.beattogether.systems/status').GetAwaiter().GetResult() | ConvertFrom-Json
    if ($null -eq $data.status) { throw 'Malformed status response' }
    $data | Select-Object name,status,minimum_app_version,use_ssl,max_players
} finally { $client.Dispose() }
