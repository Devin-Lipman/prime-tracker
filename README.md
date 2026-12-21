# Prime Scorecard Tracker

A single-page tracker for the 2027 Prime Agency Program: it scores each agency against its year-to-date targets, shows achievement levels and how many points each agency needs for the next level, and compares against 2026 final results.

## Use
The live site is at https://devin-lipman.github.io/prime-tracker/. Sign in with an approved email and click the link Supabase sends you.

- Click an agency to open its scorecard. **Edit results** enters that agency's YTD numbers for the month shown; **Import results** loads many at once.
- Roster CSV: `agency,upn,name,tenure,band,last_pct,last_possible`
- Results CSV: `agency,auto_home,specialty,business,life,loss_ratio,staff`

## Data and access
The page's code holds no agency data. The roster and results live in a private Supabase project (`prime-tracker`, Free plan). Row-level security lets only emails listed in the `prime_access` table read or change them; the database schema is in `supabase/schema.sql`.

To give someone access, run in the Supabase SQL editor: `insert into public.prime_access(email) values ('name@example.com');`

Never commit roster or results CSVs to this repository. It is public.

Free Supabase projects pause after 7 days with no activity. If the site stops loading data, open the project in the Supabase dashboard and click **Restore**.

## Scoring (2027 Guidelines)
- 6 KPIs, 10 points: Auto & Home NB 4 · Specialty & Umbrella NB 1 · Business Insurance NB 1 · Life & FFS NB 1 · Prior Month Loss Ratio Score 1 · L&A Staff 2
- Partial credit: point value × (YTD result ÷ YTD target), capped at full points
- Monthly YTD targets for new business: annual target × month ÷ 12, rounded up
- Loss Ratio Score: 105% → 0, 100% → 0.5, ≤95% → 1
- Levels: Prime ≥70% · 5★ ≥55% · 4★ ≥40% · 3★ ≥25% · 2★ ≥10%

