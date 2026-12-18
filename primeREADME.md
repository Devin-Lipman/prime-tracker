# Prime Scorecard Tracker

A single-page tracker for the 2027 Prime Agency Program: it scores each agency against its year-to-date targets, shows achievement levels and how many points each agency needs for the next level, and compares against 2026 final results.

## Use
Open the page and click **Load roster** to choose your roster CSV. Then pick the reporting month and click an agency to enter its YTD results, or use **Import results**.

- Roster CSV: `agency,upn,name,tenure,band,last_pct,last_possible`
- Results CSV: `agency,auto_home,specialty,business,life,loss_ratio,staff`

The page contains no agency data. The roster and results are saved only in the browser that loads them. Never commit roster or results CSVs to this repository.

## Scoring (2027 Guidelines)
- 6 KPIs, 10 points: Auto & Home NB 4 · Specialty & Umbrella NB 1 · Business Insurance NB 1 · Life & FFS NB 1 · Prior Month Loss Ratio Score 1 · L&A Staff 2
- Partial credit: point value × (YTD result ÷ YTD target), capped at full points
- Monthly YTD targets for new business: annual target × month ÷ 12, rounded up
- Loss Ratio Score: 105% → 0, 100% → 0.5, ≤95% → 1
- Levels: Prime ≥70% · 5★ ≥55% · 4★ ≥40% · 3★ ≥25% · 2★ ≥10%

