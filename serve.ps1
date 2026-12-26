# Shows this folder as a website on this computer only. Started by start.bat. Nothing to install.
$root = [IO.Path]::GetFullPath($PSScriptRoot).TrimEnd('\') + '\'
$types = @{ '.html'='text/html; charset=utf-8'; '.js'='text/javascript; charset=utf-8'; '.css'='text/css; charset=utf-8'; '.json'='application/json; charset=utf-8'; '.jpg'='image/jpeg'; '.svg'='image/svg+xml'; '.woff2'='font/woff2'; '.mp3'='audio/mpeg'; '.mp4'='video/mp4'; '.vtt'='text/vtt; charset=utf-8'; '.txt'='text/plain; charset=utf-8' }
$listener = $null
foreach ($port in 8720..8739) {
  $try = New-Object Net.HttpListener; $try.Prefixes.Add("http://localhost:$port/")
  try { $try.Start(); $listener = $try; break } catch { }
}
if (-not $listener) { Write-Host 'Could not start: ports 8720 to 8739 are all in use.'; exit 1 }
$url = "http://localhost:$port/"
Write-Host ''; Write-Host "  The demo is open at $url"; Write-Host '  Keep this window open while you look at it. Close it to stop.'; Write-Host ''
if (-not $env:NO_BROWSER) { Start-Process $url }
while ($listener.IsListening) {
  $c = $listener.GetContext(); $r = $c.Response
  try {
    $name = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath).TrimStart('/'); if (-not $name) { $name = 'index.html' }
    $file = [IO.Path]::GetFullPath((Join-Path $root $name))
    if (-not $file.StartsWith($root, 'OrdinalIgnoreCase') -or $file -match '\\\.git(\\|$)' -or -not [IO.File]::Exists($file)) { $r.StatusCode = 404; continue }
    $type = $types[[IO.Path]::GetExtension($file).ToLower()]; if (-not $type) { $type = 'application/octet-stream' }
    $r.ContentType = $type; $r.Headers['Accept-Ranges'] = 'bytes'; $r.Headers['Cache-Control'] = 'no-cache'
    $s = [IO.File]::OpenRead($file)
    try {
      $from = [long]0; $to = $s.Length - 1
      if ($c.Request.Headers['Range'] -match '^bytes=(\d+)-(\d*)$') { # the film: sent in pieces, so it can be skipped through
        $from = [long]$Matches[1]; if ($Matches[2]) { $to = [Math]::Min($to, [long]$Matches[2]) }
        if ($from -ge $s.Length) { $r.StatusCode = 416; continue }
        $to = [Math]::Min($to, $from + 4MB - 1); $r.StatusCode = 206; $r.Headers['Cache-Control'] = 'no-store'; $r.Headers['Content-Range'] = "bytes $from-$to/$($s.Length)"
      }
      $r.ContentLength64 = $to - $from + 1
      if ($c.Request.HttpMethod -ne 'HEAD') {
        [void]$s.Seek($from, 'Begin'); $left = $to - $from + 1; $b = New-Object byte[] 262144
        while ($left -gt 0) { $n = $s.Read($b, 0, [Math]::Min($b.Length, $left)); if ($n -le 0) { break }; $r.OutputStream.Write($b, 0, $n); $left -= $n }
      }
    } finally { $s.Close() }
  } catch { $r.Abort() } finally { try { $r.Close() } catch { } } # Abort: the browser stopped listening halfway
}
