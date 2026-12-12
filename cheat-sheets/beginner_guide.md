# MATLAB Beginner Guide — Your First Week
THE MATLAB MENTOR · youtube.com/@matlab_mentor

You don't need a 4-hour course. You need one working loop:
**import data → clean it → analyze → plot → export.** Everything else is
looking up functions as your assignments demand them.

## Day 1 — Setup and first plot (30 min)
- Open MATLAB. Find the Command Window, Editor, Workspace, Current Folder.
- Type `clc; clear all; close all;` — your session-start ritual.
- First plot:
  ```matlab
  x = linspace(0, 10, 100);
  y = sin(x);
  plot(x, y);
  xlabel('x'); ylabel('sin(x)'); title('My first plot'); grid on;
  ```
- Save it as a script (`first_plot.m`), run with F5, then section-by-section
  with Ctrl+Enter. Scripts, not command-window typing, from now on.

## Day 2 — Arrays and indexing (the whole language is arrays)
- Row vector `[1 2 3]`, column `[1; 2; 3]`, matrix `[1 2; 3 4]`.
- Indexing starts at **1**. `A(2,3)` = row 2, column 3. `A(:,1)` = first column.
  `A(end)` = last element.
- `size(A)` and `length(A)` before any operation you're unsure about.
- Element-wise vs matrix: `.*` vs `*`. This one dot causes the most famous
  error in MATLAB ("inner matrix dimensions must agree").

## Day 3 — Your data, imported
- Put a CSV next to your script. `T = readtable('data.csv');`
- `head(T)` and `summary(T)` — never analyze what you haven't inspected.
- Missing values: `ismissing`, `rmmissing`. Typos: check `min`/`max` per column.
- Practice file: `lab-workflows/sample_lab_data.csv` in this repo.

## Day 4 — Statistics you can report
- `mean`, `std`, `median` — and know which your report needs.
- Group means: `groupsummary(T, 'Group', 'mean', 'Value')`.
- Linear fit: `mdl = fitlm(T, 'Y ~ X')` — report slope, p-value, R².
- Error bars: mean ± SEM, and say so in the caption.

## Day 5 — Figures that survive your report template
- Labels with units, title, legend, white background, `grid on`.
- `hold on` to layer plots; `tiledlayout` for panels.
- `exportgraphics(gcf, 'figure.png', 'Resolution', 300)` — print quality.

## Day 6 — Errors, on purpose
Break things deliberately and read the messages: multiply mismatched shapes,
index past the end, misspell a variable. Every error names the line and the
problem. Debugging habit: `size()` everything on the failing line.

## Day 7 — One real task, start to finish
Take an actual assignment or lab dataset through the full loop with the
`templates/lab_report_template.m` skeleton. That's the skill. Everything
after this is new functions for new tasks — `help functionname` and the
channel's playlists cover those as they come.

## Where to go next
- Error fixes → Assignment Survival videos
- Lab data → Lab Workflows (`readtable_workflow.m`)
- Money models → Finance (`monte_carlo_futures.m`)
- Ocean/earth data → Ocean & Earth Data (`netcdf_sst_map.m`)
- Prettier figures → Report-Ready Plotting (`report_ready_plot.m`)
