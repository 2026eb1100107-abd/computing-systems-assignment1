"""
Mission 3, Option 1: Does workload affect performance?

Runs the same task at three workload sizes and times each run.
Task: build a list of N random numbers and sort it, then sum it.
Each size is repeated several times; the script reports min, average and max.

Run:  python workload_timer.py
Output: a results table on screen and results.csv in the same folder.
"""

import csv
import platform
import random
import time

SIZES = [100_000, 1_000_000, 5_000_000]   # small, medium, large
REPEATS = 5
SEED = 42                                  # same data every run, so runs are comparable


def task(n):
    random.seed(SEED)
    data = [random.random() for _ in range(n)]
    data.sort()
    return sum(data)


def time_task(n):
    start = time.perf_counter()
    task(n)
    return time.perf_counter() - start


def main():
    print("Python", platform.python_version(), "on", platform.system(), platform.release(),
          "-", platform.machine())
    print("Repeats per size:", REPEATS)
    print()

    task(10_000)  # warm-up run, not recorded

    rows = []
    for n in SIZES:
        times = []
        for r in range(REPEATS):
            t = time_task(n)
            times.append(t)
            print(f"size={n:>9,}  run {r + 1}: {t:.4f} s")
        avg = sum(times) / len(times)
        rows.append((n, min(times), avg, max(times), times))
        print()

    base = rows[0][2]
    print(f"{'Size':>10} | {'Min (s)':>8} | {'Avg (s)':>8} | {'Max (s)':>8} | {'x vs small':>10}")
    print("-" * 56)
    for n, mn, avg, mx, _ in rows:
        print(f"{n:>10,} | {mn:>8.4f} | {avg:>8.4f} | {mx:>8.4f} | {avg / base:>10.1f}")

    with open("results.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["size", "min_s", "avg_s", "max_s"] + [f"run{i + 1}_s" for i in range(REPEATS)])
        for n, mn, avg, mx, times in rows:
            w.writerow([n, f"{mn:.4f}", f"{avg:.4f}", f"{mx:.4f}"] + [f"{t:.4f}" for t in times])
    print("\nSaved results.csv")


if __name__ == "__main__":
    main()
