$password = "partner2026"
$user = "partner"
$host = "124.220.64.29"
$remoteDir = "~/my-blog"

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = "ssh.exe"
$psi.Arguments = "-o StrictHostKeyChecking=no $user@$host `"mkdir -p $remoteDir`""
$psi.RedirectStandardInput = $true
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.UseShellExecute = $false

$process = New-Object System.Diagnostics.Process
$process.StartInfo = $psi
$process.Start() | Out-Null

$process.StandardInput.WriteLine($password)
$process.StandardInput.Flush()

Start-Sleep -Seconds 2
$process.WaitForExit()

Write-Host "Directory created on server"

$psi2 = New-Object System.Diagnostics.ProcessStartInfo
$psi2.FileName = "scp.exe"
$psi2.Arguments = "-r . $user@$host`:$remoteDir/"
$psi2.RedirectStandardInput = $true
$psi2.RedirectStandardOutput = $true
$psi2.RedirectStandardError = $true
$psi2.UseShellExecute = $false

$process2 = New-Object System.Diagnostics.Process
$process2.StartInfo = $psi2
$process2.Start() | Out-Null

$process2.StandardInput.WriteLine($password)
$process2.StandardInput.Flush()

Start-Sleep -Seconds 30
$process2.WaitForExit()

Write-Host "Files uploaded to server"
