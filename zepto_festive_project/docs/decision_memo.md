# Decision Memo

## Headline
Five of eight focus SKUs need top-ups totalling approximately 2,117 units per week; only three commitments meet the 80% cover threshold.

## Context
The decision is whether committed weekly purchase quantities cover the festive demand plan. Committed units versus planned units by category:
- Dry Fruits & Gifting: planned 5,894.0; committed 6,090; gap +196.0
- Pooja & Decor: planned 7,356.0; committed 7,030; gap -326.0
- Snacks & Beverages: planned 10,116.0; committed 10,250; gap +134.0
- Sweets & Mithai: planned 10,290.0; committed 9,800; gap -490.0
Stock-out incidence was 22.50% of festive SKU-weeks versus 6.01% of regular SKU-weeks.

## Insight
Top-up is needed for focus SKU IDs 17, 13, 11, 19, 1; IDs 20, 6, 10 are Covered. Category-level hold-back gaps (actual weeks 85–88 versus clean-week baseline from weeks 73–84) were:
- Dry Fruits & Gifting: -3.37%
- Pooja & Decor: -2.77%
- Snacks & Beverages: -1.15%
- Sweets & Mithai: 2.12%
The hold-back results are close to zero on average, ranging from -3.37% to +2.12%. No focus SKU is marked Review by the shape flag; the mean–median gap for every focus SKU is within 0.5 × its standard deviation, so the normal-shape assumption is not flagged by this test.

## Recommendation
- Increase weekly commitments for the five Top-up-needed focus SKUs by their workbook top-up amounts; Category Planning, before supplier order cut-off next week.
- Confirm supplier capacity and lead-time feasibility for those five top-ups; Procurement, before purchase orders are released.
- Keep the three Covered focus commitments unchanged pending daily in-season monitoring; Category Operations, starting in week 89.

## Limitations
- Sales units in stock-out weeks understate unconstrained demand; the clean-week method assumes clean observations are representative.
- The uplift is a historical category average across SKUs, not a SKU-specific festive forecast.
- The normal distribution is an assumption; the mean–median flag is only a limited shape check.
- The exercise data are simulated and do not represent actual Zepto demand.
- The analysis does not model supplier capacity, inventory on hand, replenishment timing within a week or substitution.