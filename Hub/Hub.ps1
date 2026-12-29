$ErrorActionPreference='Stop'
$local=Join-Path $env:LOCALAPPDATA 'Programs\Ollama\ollama.exe'
function Connect-Ollama {
    try { $null=Invoke-RestMethod 'http://127.0.0.1:11434/api/version' -TimeoutSec 2; return } catch {}
    if(Test-Path -LiteralPath $local){Start-Process -FilePath $local -ArgumentList 'serve' -WindowStyle Hidden}
}
Write-Host 'Starting SKYNZ. Close this window to stop the Hub.'
Connect-Ollama
$hw=@{ram=0;cpu='Unknown';gpu='Unknown';free=0;installed=(Test-Path $local)}
try {
 $hw.ram=[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB,1)
 $hw.cpu=(Get-CimInstance Win32_Processor | Select-Object -First 1).Name
 $hw.gpu=((Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name + $(if($_.AdapterRAM){ ' (~'+[math]::Round($_.AdapterRAM / 1GB,1)+' GB reported)' }) }) -join ', ')
 $hw.free=[math]::Round((Get-PSDrive -Name $env:USERPROFILE.Substring(0,1)).Free / 1GB,1)
} catch {Write-Host 'Some system specifications unavailable.'}
$key=[guid]::NewGuid().ToString('N')
$port=Get-Random -Minimum 49152 -Maximum 65000
$base="http://localhost:$port"
$icon='data:image/x-icon;base64,'+[Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path (Get-Location) 'SKYNZ-START.ico')))
$page=[IO.File]::ReadAllText((Join-Path (Get-Location) 'index.html')).Replace('TOKEN_HERE',$key).Replace('ICON_HERE',$icon)
$server=New-Object Net.HttpListener
$server.Prefixes.Add("$base/")
$server.Start()
try {
 Write-Host "Open $base/ if your browser does not open."
 Start-Process "$base/"
 while($server.IsListening){
  $ctx=$server.GetContext()
  $req=$ctx.Request
  $res=$ctx.Response
  $res.Headers.Add('Cache-Control','no-store')
  $res.Headers.Add('X-Frame-Options','DENY')
  $res.Headers.Add('Referrer-Policy','no-referrer')
  $path=$req.Url.AbsolutePath
  $remote=$null
  try {
   if($req.Headers['Host'] -ne "localhost:$port"){ $res.StatusCode=403; continue }
   if($path -eq '/'){
    $res.ContentType='text/html; charset=utf-8'
    $bytes=[Text.Encoding]::UTF8.GetBytes($page)
   } elseif($req.Headers['X-Hub'] -ne $key){ $res.StatusCode=403; continue }
   elseif($path -eq '/system'){
    $bytes=[Text.Encoding]::UTF8.GetBytes(($hw | ConvertTo-Json -Compress))
   } elseif($path -eq '/start'){
    Connect-Ollama
    $bytes=[Text.Encoding]::UTF8.GetBytes('{}')
   } elseif($path -cin @('/api/tags','/api/pull','/api/generate')){
    $up=[Net.HttpWebRequest]::Create("http://127.0.0.1:11434$path")
    $up.Proxy=$null
    $up.AllowAutoRedirect=$false
    $up.Timeout=900000
    $up.ReadWriteTimeout=900000
    if($path -ne '/api/tags'){
     $up.ContentLength=$req.ContentLength64
     $up.Method='POST'
     $up.ContentType='application/json'
     $out=$up.GetRequestStream()
     try {$req.InputStream.CopyTo($out)} finally {$out.Close()}
    }
    try {$remote=$up.GetResponse()} catch [Net.WebException] {
     $remote=$_.Exception.Response
     if(!$remote){throw}
    }
    $res.StatusCode=[int]$remote.StatusCode
    $res.SendChunked=$true
    $stream=$remote.GetResponseStream()
    $buff=New-Object byte[] 8192
    while(($n=$stream.Read($buff,0,$buff.Length)) -gt 0){
     $res.OutputStream.Write($buff,0,$n)
     $res.OutputStream.Flush()
    }
    continue
   } else {$res.StatusCode=404;continue}
   $res.OutputStream.Write($bytes,0,$bytes.Length)
  } catch {
    try {$res.StatusCode=503} catch {}
  } finally {
   if($remote){$remote.Close()}
   try {$res.Close()} catch {}
  }
 }
} finally {$server.Close()}
