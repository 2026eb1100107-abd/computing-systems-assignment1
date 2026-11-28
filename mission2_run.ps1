# Mission 2 driver: samples the system while running workload_timer.py
# Stages: BEFORE (idle ~10 s) -> DURING (program running) -> AFTER/CLOSING (program exited, ~15 s)
Set-Location $PSScriptRoot
$job = Start-Job -ScriptBlock { param($d) Set-Location $d; & "$d\sample_system.ps1" -Seconds 45 -Out "$d\mission2_samples.csv" } -ArgumentList $PSScriptRoot
Start-Sleep -Seconds 10
"START_PROGRAM " + (Get-Date -Format 'HH:mm:ss') | Out-File mission2_markers.txt -Encoding utf8
$p = Start-Process python -ArgumentList 'workload_timer.py' -PassThru -NoNewWindow -RedirectStandardOutput mission2_program_output.txt
Start-Sleep -Milliseconds 1500
$pp = Get-Process -Id $p.Id -ErrorAction SilentlyContinue
if ($pp) { "PROGRAM_MEM_MB {0:F0} THREADS {1}" -f ($pp.WorkingSet64/1MB), $pp.Threads.Count | Out-File mission2_markers.txt -Append -Encoding utf8 }
$peak = 0
while (-not $p.HasExited) {
  $pp = Get-Process -Id $p.Id -ErrorAction SilentlyContinue
  if ($pp -and $pp.WorkingSet64 -gt $peak) { $peak = $pp.WorkingSet64 }
  Start-Sleep -Milliseconds 250
}
"PROGRAM_PEAK_MEM_MB {0:F0}" -f ($peak/1MB) | Out-File mission2_markers.txt -Append -Encoding utf8
"END_PROGRAM " + (Get-Date -Format 'HH:mm:ss') | Out-File mission2_markers.txt -Append -Encoding utf8
Wait-Job $job | Out-Null
Receive-Job $job
