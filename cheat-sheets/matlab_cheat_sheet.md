# MATLAB Cheat Sheet — THE MATLAB MENTOR
Practical MATLAB for students with real data and real deadlines.
More at youtube.com/@matlab_mentor · Code: github repo (free, MIT)

## Session start (every script)
```matlab
clc; clear all; close all;   % clean window, workspace, figures
```

## 10 commands that do 80% of student MATLAB
| Command | What it does | Example |
|---|---|---|
| `size` / `length` | Shape of an array — check before you multiply | `size(A)` → `[3 4]` |
| `linspace` | Evenly spaced points | `x = linspace(0, 10, 100);` |
| `plot` | Line plot | `plot(x, sin(x))` |
| `hold on` / `hold off` | Keep both plots on one axes | `plot(x,y1); hold on; plot(x,y2)` |
| `xlabel/ylabel/title` | Labels — always with units | `xlabel('Time (s)')` |
| `mean` / `std` | Average / spread | `mean(data)`, `std(data)` |
| `readtable` | Import CSV/Excel as a table | `T = readtable('data.csv');` |
| `find` | Indices where a condition holds | `idx = find(T.Temp > 30);` |
| `for` loop | Repeat with an index | `for i = 1:10 ... end` |
| `exportgraphics` | Save figure at print quality | `exportgraphics(gcf,'fig.png','Resolution',300)` |

## The 5 errors you'll meet first
1. **Inner matrix dimensions must agree** — shapes don't fit. Check `size(A)`, `size(B)`. Wanted element-wise? Use `.*` `./` `.^`. Row vs column? Transpose with `.'`
2. **Index exceeds array bounds** — MATLAB counts from 1; index ≤ `length(x)`. `x(end)` is last, `x(end+1)` appends.
3. **Undefined function or variable** — typo, or the variable was never created (stale workspace lies). `clear all` and rerun top to bottom.
4. **Second plot erases the first** — default behavior. `hold on` between plots.
5. **Table import mangled** — use `readtable` + `detectImportOptions`; check `head(T)` and `summary(T)` before analyzing.

## Operators that bite
- `*` matrix multiply vs `.*` element-wise — the dot decides
- `'` conjugate transpose vs `.'` plain transpose (complex data!)
- `=` assign vs `==` compare; `~=` not equal; `&&`/`||` scalar, `&`/`|` element-wise
- `;` suppresses output and ends rows: `[1 2; 3 4]`
- `:` range: `1:2:10` → 1 3 5 7 9 · `end` = last index

## Plotting essentials
```matlab
figure('Color','w');
plot(x, y, 'LineWidth', 1.5); hold on;
scatter(x2, y2, 'filled'); hold off;
xlabel('X (units)'); ylabel('Y (units)');
title('What this shows'); legend('Model','Data'); grid on;
```
Separate panels: `tiledlayout(2,1); nexttile; plot(...); nexttile; plot(...)`
Error bars: `errorbar(x, means, sems, 'o-')` — define the bars in your caption.

## Data workflow (lab reports)
```matlab
T = readtable('data.csv');        % import
head(T); summary(T);              % inspect before trusting
T = rmmissing(T);                 % handle missing deliberately
groupsummary(T,'Group','mean','Value')   % group stats
mdl = fitlm(T,'Y ~ X');           % linear model: slope, p, R^2
```

## Debugging in 30 seconds
1. Read the error's line number. 2. `size()` everything on that line.
3. Run section-by-section (`Ctrl+Enter`). 4. Comment out half the script.
5. `dbstop if error` drops you into the workspace at the failure point.
