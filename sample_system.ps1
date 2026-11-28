# Samples CPU %, available memory, process count, disk and network activity once per second.
# Usage: powershell -File sample_system.ps1 -Seconds 60 -Out mission2_samples.csv
param([int]$Seconds = 60, [string]$Out = "mission2_samples.csv")

$counters = @(
  '\Processor(_Total)\% Processor Time',
  '\Memory\Available MBytes',
  '\System\Processes',
  '\System\Threads',
  '\PhysicalDisk(_Total)\Disk Bytes/sec',
  '\Network Interface(*)\Bytes Total/sec'
)
"time,cpu_pct,avail_mb,processes,threads,disk_kbps,net_kbps" | Out-File $Out -Encoding utf8
for ($i = 0; $i -lt $Seconds; $i++) {
  $s = (Get-Counter -Counter $counters -ErrorAction SilentlyContinue).CounterSamples
  $cpu  = ($s | Where-Object Path -like '*processor time').CookedValue
  $mem  = ($s | Where-Object Path -like '*available mbytes').CookedValue
  $proc = ($s | Where-Object Path -like '*\system\processes').CookedValue
  $thr  = ($s | Where-Object Path -like '*\system\threads').CookedValue
  $disk = ($s | Where-Object Path -like '*disk bytes/sec').CookedValue
  $net  = (($s | Where-Object Path -like '*bytes total/sec').CookedValue | Measure-Object -Sum).Sum
  $line = "{0},{1:F1},{2:F0},{3},{4},{5:F0},{6:F0}" -f (Get-Date -Format 'HH:mm:ss'), $cpu, $mem, $proc, $thr, ($disk/1KB), ($net/1KB)
  $line | Out-File $Out -Append -Encoding utf8
}
