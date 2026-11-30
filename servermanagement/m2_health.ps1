# NET 2220 Milestone 2 Windows read-only health check
# Reports identity, required services, volume free space, and listening TCP ports.
# This script does not change services, disks, firewall rules, or files.

Write-Output '=== Identity and timestamp ==='
whoami
hostname
Get-Date -Format 'yyyy-MM-dd HH:mm:ss K'

Write-Output "`n=== Required service status ==="
$requiredServices = @('W3SVC', 'LanmanServer')
$serviceReport = foreach ($serviceName in $requiredServices) {
    $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

    if ($null -ne $service) {
        [pscustomobject]@{
            Name        = $service.Name
            DisplayName = $service.DisplayName
            Status      = $service.Status
        }
    }
    else {
        [pscustomobject]@{
            Name        = $serviceName
            DisplayName = 'Service not found'
            Status      = 'NotFound'
        }
    }
}
$serviceReport | Format-Table -AutoSize

Write-Output "`n=== Volume free space ==="
$volumeReport = foreach ($volume in (Get-Volume -ErrorAction SilentlyContinue)) {
    $location = $volume.Path
    if ($volume.DriveLetter) {
        $location = "$($volume.DriveLetter):"
    }

    $sizeGiB = $null
    $freeGiB = $null
    $freePercent = $null

    if ($volume.Size -gt 0) {
        $sizeGiB = [math]::Round($volume.Size / 1GB, 2)
        $freeGiB = [math]::Round($volume.SizeRemaining / 1GB, 2)
        $freePercent = [math]::Round(($volume.SizeRemaining / $volume.Size) * 100, 1)
    }

    [pscustomobject]@{
        DriveOrPath   = $location
        Label         = $volume.FileSystemLabel
        FileSystem    = $volume.FileSystem
        Health        = $volume.HealthStatus
        SizeGiB       = $sizeGiB
        FreeGiB       = $freeGiB
        FreePercent   = $freePercent
    }
}
$volumeReport | Format-Table -AutoSize

Write-Output "`n=== Listening TCP ports ==="
$tcpListeners = @(
    Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue |
        Sort-Object LocalPort, LocalAddress |
        Select-Object LocalAddress, LocalPort, OwningProcess
)

if ($tcpListeners.Count -gt 0) {
    $tcpListeners | Format-Table -AutoSize
}
else {
    Write-Output 'No listening TCP ports were returned.'
}

if ($tcpListeners | Where-Object { $_.LocalPort -eq 80 }) {
    Write-Output 'HTTP check: a listener on TCP port 80 was found.'
}
else {
    Write-Output 'HTTP check: no listener on TCP port 80 was found.'
}
