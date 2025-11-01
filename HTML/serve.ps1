$folder = 'C:\project\HTML'
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add('http://localhost:8000/')
$listener.Start()
Write-Output "Serving $folder at http://localhost:8000/ - press Ctrl+C to stop"
while ($listener.IsListening) {
    $context = $listener.GetContext()
    $request = $context.Request
    $path = $request.Url.AbsolutePath.TrimStart('/')
    if ([string]::IsNullOrEmpty($path)) { $path = 'TEST1.html' }
    $localPath = Join-Path $folder $path -Resolve
    if (-not (Test-Path $localPath)) {
        $context.Response.StatusCode = 404
        $bytes = [System.Text.Encoding]::UTF8.GetBytes('404 - Not Found')
        $context.Response.OutputStream.Write($bytes,0,$bytes.Length)
        $context.Response.Close()
        continue
    }
    try {
        $bytes = [System.IO.File]::ReadAllBytes($localPath)
        $context.Response.ContentLength64 = $bytes.Length
        $context.Response.OutputStream.Write($bytes,0,$bytes.Length)
        $context.Response.Close()
    } catch {
        $context.Response.StatusCode = 500
        $context.Response.Close()
    }
}
