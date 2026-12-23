# Monte Carlo in MATLAB — 5 Exercises (with solutions)

Companion to [`monte_carlo_futures.m`](monte_carlo_futures.m) and the
MATLAB Financial Modeling video on THE MATLAB MENTOR.
*Education about modeling, not financial advice. Every number below depends
on the assumptions you choose — changing them is the point of the exercises.*

Work each exercise before opening
[`monte_carlo_exercises_solutions.m`](monte_carlo_exercises_solutions.m).
Run the solutions section by section (`Ctrl+Enter`); `rng(42)` keeps your
results reproducible while you experiment.

## 1. One future vs. many
Simulate a single 30-year path starting at $1,000, adding $500/year, with
annual returns drawn from Normal(mean 7%, sd 16%). Plot it. Then simulate
10,000 paths and plot the median and 10–90% band.
**Check:** why is the single path a misleading summary, even if it is
"a possible future"?

## 2. Read the spread, not just the median
From your 10,000 final balances, report the 10th, 50th, and 90th
percentiles and the probability of ending below total contributions
($1,000 + 30 × $500 = $16,000).
**Check:** `prctile(final,10)` vs `mean(final)` — which one would a
headline quote, and which one should a planner look at?

## 3. Volatility drag
Repeat the simulation with volatility 0%, 16%, and 30%, holding the mean
return at 7%. Compare medians.
**Check:** the mean return never changed — why does the median outcome
fall as volatility rises? (Hint: a −50% year needs +100% to recover.)

## 4. Savings rate vs. return chasing
Compare (a) adding $500/year at 7% mean return with (b) adding
$1,000/year at 5% mean return, same 16% volatility. Compare medians and
10th percentiles.
**Check:** which lever — saving more or assuming higher returns — moves
the unlucky outcome more? What does that suggest you control?

## 5. Break the model on purpose
The Normal-return assumption is a simplification. Replace it with returns
drawn so that 1 year in 20 is a −35% crash year (and normal otherwise),
then re-read the 10th percentile.
**Check:** which summary statistic moved most, and why do real returns'
"fat tails" matter more for the bad outcomes than the median?

## Common mistakes this set is designed to catch
- Forgetting `rng(...)`, then "discovering" a different answer every run.
- Using `rand` (uniform) where the model says `randn` (normal).
- Adding the yearly contribution before vs. after growth without saying
  which — state your timing assumption in a comment.
- Reporting only `mean(final)`: a few lucky paths pull the mean far above
  what the typical (median) path achieves.
- Presenting a simulation as a prediction. It is a spread of possibilities
  under stated assumptions — nothing more.
