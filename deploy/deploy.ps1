#Requires -Version 7.0
<#
.SYNOPSIS
    Uploads a tagged release to https://cyber.jeremybrice.com over SFTP and verifies it.

.DESCRIPTION
    Credentials come ONLY from the CyberByte.Creds DPAPI store entry
    'cyber_bookmarks' (%LOCALAPPDATA%\CyberByte\creds\cyber_bookmarks.cred),
    encrypted for the current Windows user on this machine. There is no
    cleartext fallback. Create or replace the entry with:

        Set-ProjectCred cyber_bookmarks           # prompts; add -Force to replace

        HOST         sftp host
        USER         sftp user
        PASS         password
        FINGERPRINT  ssh-ed25519 255 <base64>     # from -ScanHostKey, required
        PORT         optional, default 22
        REMOTE_PATH  optional, default /

    Only the files in $siteFiles are uploaded, exported from the release tag
    with git archive, never from the working tree. Nothing on the server is
    deleted. The password never touches disk or a command line: WinSCP expands
    %PROJ_SFTP_PASS% from its environment. Never feed WinSCP commands through
    stdin; it echoes them, password included.

    Exit code 0 only when the upload and every live check passed.

.PARAMETER Tag
    Release tag to upload. Default: the tag pointing at HEAD.

.PARAMETER DryRun
    Connect and list the remote folder. Nothing is written.

.PARAMETER ScanHostKey
    Print the host key of this SFTP host, without logging in, and stop.
    Compare it with the hosting control panel before storing it as FINGERPRINT.
#>
[CmdletBinding(DefaultParameterSetName = 'Deploy')]
param(
    [Parameter(ParameterSetName = 'Deploy')][string]$Tag,
    [Parameter(ParameterSetName = 'Deploy')][switch]$DryRun,
    [Parameter(ParameterSetName = 'Scan', Mandatory)][string]$ScanHostKey,
    [Parameter(ParameterSetName = 'Scan')][int]$Port = 22
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $PSScriptRoot
$credName   = 'cyber_bookmarks'
$siteUrl    = 'https://cyber.jeremybrice.com'
# .htaccess first, so its rules are in place before the page is.
$siteFiles  = '.htaccess', 'favicon.ico', 'favicon.svg', 'apple-touch-icon.png', 'index.html'

# -- Locate WinSCP -----------------------------------------------------------
$winscpCmd = Get-Command 'winscp.com' -ErrorAction SilentlyContinue
$winscp = if ($winscpCmd) { $winscpCmd.Source } else {
    @(
        "$env:LOCALAPPDATA\Programs\WinSCP\WinSCP.com"
        "$env:ProgramFiles\WinSCP\WinSCP.com"
        "${env:ProgramFiles(x86)}\WinSCP\WinSCP.com"
    ) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
}
if (-not $winscp) { throw 'WinSCP not found. Install it with: winget install WinSCP.WinSCP' }

# -- Host key scan -----------------------------------------------------------
# WinSCPnet.dll is a .NET Framework build, so it runs in Windows PowerShell 5.1.
if ($PSCmdlet.ParameterSetName -eq 'Scan') {
    $scan = {
        param([string]$Dll, [string]$HostName, [int]$Port)
        $ErrorActionPreference = 'Stop'
        Add-Type -Path $Dll
        $options = New-Object WinSCP.SessionOptions -Property @{
            Protocol = [WinSCP.Protocol]::Sftp; HostName = $HostName; PortNumber = $Port
        }
        $session = New-Object WinSCP.Session
        try { $session.ScanFingerprint($options, 'SHA-256') } finally { $session.Dispose() }
    }
    $dll = Join-Path (Split-Path $winscp) 'WinSCPnet.dll'
    $key = [string](powershell.exe -NoProfile -NonInteractive -Command $scan -args $dll, $ScanHostKey, $Port)
    if ($LASTEXITCODE -ne 0 -or -not $key) { throw "Could not read a host key from ${ScanHostKey}:$Port." }
    Write-Host "FINGERPRINT for ${ScanHostKey}:${Port}"
    Write-Host "  $key"
    exit 0
}

# -- Load credentials from the DPAPI store -----------------------------------
Import-Module CyberByte.Creds
try { $credText = Get-ProjectCred $credName }
catch { throw "Cannot read DPAPI store entry '$credName': $($_.Exception.Message)" }

# Split on the first ':' or '=' only, so a password containing either survives.
$cred = @{ port = '22'; remote_path = '/' }
foreach ($line in ($credText -split '\r?\n')) {
    $trimmed = $line.Trim()
    if ($trimmed.StartsWith('#')) { continue }
    $idx = $trimmed.IndexOfAny([char[]]@(':', '='))
    if ($idx -lt 1) { continue }
    $value = $trimmed.Substring($idx + 1).Trim()
    if ($value) { $cred[$trimmed.Substring(0, $idx).Trim().ToLower()] = $value }
}
foreach ($required in 'host', 'user', 'pass', 'fingerprint') {
    if (-not $cred.ContainsKey($required)) {
        throw "DPAPI store entry '$credName' is missing $($required.ToUpper()). Fix it with: Set-ProjectCred $credName -Force"
    }
}
$remoteBase = $cred['remote_path'].TrimEnd('/')

# Host-key checking is mandatory. The script file holds the host and user, not
# the password, and is removed afterwards.
function Invoke-WinScp([string[]]$Commands) {
    $userEnc = [uri]::EscapeDataString($cred['user'])
    $script  = Join-Path $env:TEMP "cyber-deploy-$([guid]::NewGuid().ToString('N')).txt"
    try {
        [IO.File]::WriteAllLines($script, [string[]](@(
            'option batch abort'
            'option confirm off'
            "open sftp://$userEnc@$($cred['host']):$($cred['port']) -password=`"%PROJ_SFTP_PASS%`" -hostkey=`"$($cred['fingerprint'])`""
        ) + $Commands + @('close', 'exit')), [Text.UTF8Encoding]::new($false))
        # WinSCP expands the variable before it parses quotes, so double any ".
        $env:PROJ_SFTP_PASS = $cred['pass'].Replace('"', '""')
        & $winscp /ini=nul /script="$script" | Out-Host
        if ($LASTEXITCODE -ne 0) { throw "WinSCP exited with code $LASTEXITCODE; see its output above." }
    } finally {
        Remove-Item Env:PROJ_SFTP_PASS -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $script -Force -ErrorAction SilentlyContinue
    }
}

if ($DryRun) {
    Invoke-WinScp @("ls `"$remoteBase/`"")
    Write-Host "Dry run: connected and listed $remoteBase/. Nothing was written. A deploy uploads: $($siteFiles -join ', ')"
    exit 0
}

# -- Resolve the release tag -------------------------------------------------
if (-not $Tag) {
    $Tag = git -C $projectDir describe --tags --exact-match HEAD 2>$null
    if ($LASTEXITCODE -ne 0) { throw 'HEAD is not tagged. Tag the release first, or pass -Tag <tag>.' }
}
git -C $projectDir rev-parse --verify --quiet "refs/tags/${Tag}^{commit}" | Out-Null
if ($LASTEXITCODE -ne 0) { throw "Tag '$Tag' not found." }

$workDir = Join-Path $env:TEMP "cyber-deploy-$([guid]::NewGuid().ToString('N'))"
try {
    # -- Stage from the tag --------------------------------------------------
    New-Item -ItemType Directory -Path $workDir | Out-Null
    $zip = Join-Path $workDir 'release.zip'
    git -C $projectDir -c core.autocrlf=false archive --format=zip -o $zip $Tag -- @siteFiles
    if ($LASTEXITCODE -ne 0) { throw "git archive $Tag failed; the tag must contain: $($siteFiles -join ', ')" }
    $stage = Join-Path $workDir 'site'
    Expand-Archive -LiteralPath $zip -DestinationPath $stage

    # -- Upload --------------------------------------------------------------
    Write-Host "Deploying $Tag to $siteUrl"
    Invoke-WinScp @($siteFiles | ForEach-Object {
        "put -transfer=binary `"$(Join-Path $stage $_)`" `"$remoteBase/$_`""
    })

    # -- Verify the live site ------------------------------------------------
    $failed = 0
    function Test-Live([string]$What, [bool]$Ok) {
        if ($Ok) { Write-Host "  ok    $What" } else { Write-Host "  FAIL  $What" -ForegroundColor Red; $script:failed++ }
    }
    $web = @{ SkipHttpErrorCheck = $true; MaximumRedirection = 0; TimeoutSec = 30; ErrorAction = 'SilentlyContinue' }
    foreach ($file in $siteFiles -ne '.htaccess') {
        $path = if ($file -eq 'index.html') { '' } else { $file }
        $live = Join-Path $workDir 'live.bin'
        Remove-Item -LiteralPath $live -Force -ErrorAction SilentlyContinue
        $r = Invoke-WebRequest "$siteUrl/$path" @web -OutFile $live -PassThru
        $same = $r.StatusCode -eq 200 -and
                (Get-FileHash -LiteralPath $live).Hash -eq (Get-FileHash -LiteralPath (Join-Path $stage $file)).Hash
        Test-Live "/$path matches $Tag" $same
        if ($file -eq 'index.html') {
            Test-Live 'header: frame-ancestors none' ("$($r.Headers['Content-Security-Policy'])" -eq "frame-ancestors 'none'")
            Test-Live 'header: Referrer-Policy no-referrer' ("$($r.Headers['Referrer-Policy'])" -eq 'no-referrer')
            Test-Live 'header: X-Content-Type-Options nosniff' ("$($r.Headers['X-Content-Type-Options'])" -eq 'nosniff')
            Test-Live 'header: HSTS' ([bool]"$($r.Headers['Strict-Transport-Security'])")
        }
    }
    Test-Live '/.htaccess is not served' ((Invoke-WebRequest "$siteUrl/.htaccess" @web).StatusCode -in 403, 404)
    $plain = Invoke-WebRequest ($siteUrl -replace '^https:', 'http:') @web -AllowInsecureRedirect
    Test-Live 'http redirects to https' ($plain.StatusCode -eq 301 -and "$($plain.Headers['Location'])" -like 'https://*')

    if ($failed) { Write-Host "Uploaded, but $failed live check(s) FAILED." -ForegroundColor Red; exit 1 }
    Write-Host "Deploy of $Tag complete and verified; nothing on the server was deleted." -ForegroundColor Green
    exit 0
} finally {
    Remove-Item -LiteralPath $workDir -Recurse -Force -ErrorAction SilentlyContinue
}
