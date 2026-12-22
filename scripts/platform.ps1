# Cross-platform PowerShell helper for Windows (equivalent to Makefile)
param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("up-infra","up-core","up-all","up-ops","down","logs","health")]
    [string]$Action
)

switch ($Action) {
    "up-infra" { docker compose --profile infra up -d }
    "up-core"  { docker compose --profile infra --profile core up -d --build }
    "up-all"   { docker compose --profile infra --profile core --profile commerce --profile ai --profile control-plane up -d --build }
    "up-ops"   { docker compose --profile ops up -d }
    "down"     { docker compose --profile infra --profile core --profile commerce --profile ai --profile control-plane --profile ops down }
    "logs"     { docker compose logs -f --tail=100 }
    "health"   {
        $port = if ($env:GATEWAY_HTTP_PORT) { $env:GATEWAY_HTTP_PORT } else { "8080" }
        $paths = @("/health","/api/auth/healthz/ready","/api/payments/health","/api/notifications/health","/api/files/health","/api/chat/health","/api/search/health","/api/geo/health","/api/control-plane/health")
        foreach ($p in $paths) {
            try {
                $r = Invoke-WebRequest -UseBasicParsing -Uri "http://localhost:$port$p" -TimeoutSec 5
                Write-Host ("  {0,-32} -> HTTP {1}" -f $p, $r.StatusCode)
            } catch {
                $code = if ($_.Exception.Response) { [int]$_.Exception.Response.StatusCode } else { "DOWN" }
                Write-Host ("  {0,-32} -> HTTP {1}" -f $p, $code)
            }
        }
    }
}
