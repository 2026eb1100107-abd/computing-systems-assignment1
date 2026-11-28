# Computing Systems Investigator – Mission 3, Option 1

**Question:** Does workload size affect performance?

`workload_timer.py` builds a list of N random numbers (fixed seed), sorts it and sums it, at three sizes
(100,000 / 1,000,000 / 5,000,000). Each size runs 5 times and the script reports min, average and max time.

## How to run (local)

Requires Python 3 (tested with Python 3.14.7 on Windows 11, 64-bit, AMD Ryzen 5 7430U, 8 GB RAM).
No extra packages are needed.

```
python workload_timer.py
```

Output: a results table in the terminal and `results.csv` in the same folder.
Close other heavy applications first; background load changes the timings.

## Files

| File | What it is |
|---|---|
| `workload_timer.py` | The artefact: the timed workload program |
| `run1_output.txt` | Run 1 output (normal use) |
| `run2_output.txt`, `results_run2.csv` | Run 2 output (run while the system was being sampled for Mission 2) |
| `results_run3.csv` | Run 3 (run by hand after a restart) |
| `results_run4.csv` | Run 4 (run by hand with Task Manager open, Figure 4) |
| `sample_system.ps1` | Samples CPU %, available memory, processes, threads, disk and network once per second |
| `mission2_run.ps1` | Mission 2 driver: samples 10 s before, during and after running the program |
| `mission2_samples.csv`, `mission2_markers.txt` | Mission 2 raw evidence |

## Mission 2 sampling (Windows PowerShell)

```
powershell -ExecutionPolicy Bypass -File mission2_run.ps1
```

All code ran **locally** on the laptop above. No cloud environment was used.
