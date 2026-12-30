# MATLAB Mentor — Free Code & Resources

Practical MATLAB for students with real data and real deadlines.
Companion code for **[THE MATLAB MENTOR](https://youtube.com/@matlab_mentor)** on YouTube —
new long videos Tue + Fri, Shorts all week.

Every script here is free to use for coursework, labs, and projects (MIT license).
Each folder pairs with a video that walks through the code line by line.

## Start here
- **[MATLAB Cheat Sheet](cheat-sheets/matlab_cheat_sheet.md)** — 10 commands, 5 errors, plotting essentials on one page ([PDF](cheat-sheets/matlab_cheat_sheet.pdf))
- **[Beginner Guide](cheat-sheets/beginner_guide.md)** — the first-week path: setup, syntax, your first plot, your first lab workflow

## Assignment Survival
- [`error_fixes_demo.m`](assignment-survival/error_fixes_demo.m) — "Inner matrix dimensions must agree": the 3 causes and the `size()` habit that fixes them
- [`session_start.m`](assignment-survival/session_start.m) — `clc; clear all; close all` and why stale state causes half your bugs
-  **[Fix the Error — 6 exercises](assignment-survival/error_exercises.md)** — `*` vs `.*`, index bounds, reshape, shadowing, `readtable` header traps; worked solutions in [`error_exercises_solutions.m`](assignment-survival/error_exercises_solutions.m)

## Lab Workflows
- [`readtable_workflow.m`](lab-workflows/readtable_workflow.m) — Excel/CSV → clean table → stats → report figure, with [`sample_lab_data.csv`](lab-workflows/sample_lab_data.csv) to practice on

## MATLAB for Finance
- [`compound_growth.m`](finance/compound_growth.m) — what $1,000 + $500/year becomes, assumptions stated
- [`monte_carlo_futures.m`](finance/monte_carlo_futures.m) — 10,000 simulated futures instead of one misleading curve
- **[Monte Carlo — 5 exercises](finance/monte_carlo_exercises.md)** — volatility drag, savings rate vs. return chasing, crash years; worked solutions in [`monte_carlo_exercises_solutions.m`](finance/monte_carlo_exercises_solutions.m)
- *Education about modeling, not financial advice.*

## Statistics for Lab Reports
- **[ANOVA — 5 exercises](statistics/anova_exercises.md)** — run it, check F by hand, write the report sentence (and the one you must not write); unequal group sizes and which-function decisions; worked solutions in [`anova_exercises_solutions.m`](statistics/anova_exercises_solutions.m)

## Ocean & Earth Data
- [`netcdf_sst_map.m`](ocean-data/netcdf_sst_map.m) — read a NetCDF file and draw an honest sea-surface-temperature map with units

## Report-Ready Plotting
- [`report_ready_plot.m`](plotting/report_ready_plot.m) — error bars, legend, labels, and a 300-dpi `exportgraphics` figure your report deserves

## Templates
- [`lab_report_template.m`](templates/lab_report_template.m) — sectioned script skeleton: import → clean → analyze → figure → export
- [`project_template.m`](templates/project_template.m) — general project skeleton with parameters up top

## How to use
Download the folder you need (or clone the repo), open the `.m` file, and run it
section by section (`Ctrl+Enter`). Comments explain every step. Stuck on an
error? The [Assignment Survival playlist](https://youtube.com/@matlab_mentor) covers the classics.

## License
MIT — use it, adapt it, hand it in (with your own work on top). Attribution appreciated, not required.
