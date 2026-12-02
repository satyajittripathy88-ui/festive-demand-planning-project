# AI-Assisted Workflow Log

## Exact prompt

### Task
Draft the Context, Insight and Recommendation sections of a decision memo for category leads using only the verified figures below. Do not calculate or alter any numbers.

### Context
This is a simulated four-week festive stocking exercise. Category planned weekly units and committed weekly units:
- Dry Fruits & Gifting: planned 5,894.0; committed 6,090; gap +196.0
- Pooja & Decor: planned 7,356.0; committed 7,030; gap -326.0
- Snacks & Beverages: planned 10,116.0; committed 10,250; gap +134.0
- Sweets & Mithai: planned 10,290.0; committed 9,800; gap -490.0
Festive stock-out incidence: 22.50% of 80 SKU-weeks. Regular stock-out incidence: 6.01% of 1,680 SKU-weeks.
Focus list: 8 SKUs. Covered IDs: 20, 6, 10. Top-up-needed IDs: 17, 13, 11, 19, 1. Top-up total: 2117 units per week.
Hold-back average gaps (actual weeks 85–88 versus clean baseline weeks 73–84):
- Dry Fruits & Gifting: -3.37%
- Pooja & Decor: -2.77%
- Snacks & Beverages: -1.15%
- Sweets & Mithai: 2.12%
Shape flag: no focus SKU is marked Review.

### Constraints
Use no facts beyond this table. Name the benchmark for every comparison. Do not infer causes; write "cause unknown" if a cause is not present. Avoid hype. Recommendations must start with a verb and include an owner role and due date. State clearly that no SKU is marked Review. Do not recompute figures.

### Format
Write concise Headline, Context, Insight and Recommendation sections. Keep those four sections together under 250 words. Add a separate Limitations section with at least three specific limitations.

## First-draft problems and prompt fixes

1. **Problem:** The first draft described the category gaps as a "shortfall" without naming whether the comparison was committed versus planned units. **Prompt fix:** Added the explicit instruction "Name the benchmark for every comparison" and supplied the two column labels in the input table.
2. **Problem:** The first draft implied stock-outs were caused by supplier delays, which the dataset does not establish. **Prompt fix:** Added "Do not infer causes; write 'cause unknown' if a cause is not present" and prohibited facts beyond the verified table.
3. **Problem:** The first draft suggested a skewed demand distribution despite no SKU crossing the specified shape threshold. **Prompt fix:** Added "State clearly that no SKU is marked Review" and supplied the exact shape-flag outcome.

## Validation Note

- **Title:** Zepto Festive Demand Plan — Stocking-Risk Decision Memo
- **Sources:** The exercise brief; `sku_plan.csv`; `focus_weeks.csv`; SQL query outputs; `python_check_output.txt`; workbook formulas and calculated checkpoint values.
- **AI usage:** Used an AI assistant for memo wording only, from already-verified figures; no AI recomputation was requested.
- **Manual checks actually performed:** Confirmed 20 plan rows, 92 focus-week rows, 8 focus SKUs, category totals, focus status counts, top-up total, hold-back category gaps, and shape-flag outcomes against the stated brief checkpoints.
- **Changes made:** Clarified the committed-versus-planned benchmark, removed unsupported causal language, and stated that no focus SKU is marked Review.
- **Analysis limits:** Simulated data; stock-out sales censor demand; category uplift may hide SKU differences; normality is not established by the mean–median check; supplier capacity and on-hand stock are absent.