param(
  [int]$Port = 4173
)
$root = Join-Path $PSScriptRoot 'dist'
if (-not (Test-Path -LiteralPath (Join-Path $root 'index.html'))) {
  Write-Host 'The built site was not found. Extract the complete ZIP, then run Start Site.bat.' -ForegroundColor Red
  Read-Host 'Press Enter to close'
  exit 1
}
$listener = [System.Net.HttpListener]::new()
$prefix = "http://127.0.0.1:$Port/"
$listener.Prefixes.Add($prefix)
try {
  $listener.Start()
} catch {
  Write-Host "Could not start the local site at $prefix. Close another copy if it is already running." -ForegroundColor Red
  Read-Host 'Press Enter to close'
  exit 1
}
Write-Host "Serving the site at $prefix"
Write-Host 'Keep this window open while browsing. Press Ctrl+C to stop the local server.'
Start-Process $prefix
$mime = @{
  '.html' = 'text/html; charset=utf-8'
  '.js' = 'text/javascript; charset=utf-8'
  '.css' = 'text/css; charset=utf-8'
  '.json' = 'application/json; charset=utf-8'
  '.png' = 'image/png'
  '.jpg' = 'image/jpeg'
  '.jpeg' = 'image/jpeg'
  '.svg' = 'image/svg+xml'
  '.webp' = 'image/webp'
  '.ico' = 'image/x-icon'
  '.woff' = 'font/woff'
  '.woff2' = 'font/woff2'
}
try {
  while ($listener.IsListening) {
    $context = $listener.GetContext()
    try {
      $relative = [Uri]::UnescapeDataString($context.Request.Url.AbsolutePath.TrimStart('/'))
      if ([string]::IsNullOrWhiteSpace($relative)) { $relative = 'index.html' }
      $candidate = [IO.Path]::GetFullPath((Join-Path $root $relative))
      $rootFull = [IO.Path]::GetFullPath($root) + [IO.Path]::DirectorySeparatorChar
      if (-not $candidate.StartsWith($rootFull, [StringComparison]::OrdinalIgnoreCase) -and $candidate -ne [IO.Path]::GetFullPath((Join-Path $root 'index.html'))) {
        $context.Response.StatusCode = 403
      } elseif (Test-Path -LiteralPath $candidate -PathType Leaf) {
        $bytes = [IO.File]::ReadAllBytes($candidate)
        $extension = [IO.Path]::GetExtension($candidate).ToLowerInvariant()
        $context.Response.ContentType = $mime[$extension]
        if (-not $context.Response.ContentType) { $context.Response.ContentType = 'application/octet-stream' }
        $context.Response.ContentLength64 = $bytes.Length
        $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
      } else {
        $context.Response.StatusCode = 404
      }
    } catch {
      $context.Response.StatusCode = 500
    } finally {
      $context.Response.OutputStream.Close()
    }
  }
} finally {
  $listener.Stop()
  $listener.Close()
}
