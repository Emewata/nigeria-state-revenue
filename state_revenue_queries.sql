-- 1. Create the table for the cleaned data
CREATE TABLE state_revenue (
  state text, paye numeric, direct_assessment numeric, road_taxes numeric,
  stamp_duties numeric, capital_gain_tax numeric, withholding_tax numeric,
  other_taxes numeric, lga_revenue numeric, total_tax numeric,
  mdas_revenue numeric, total numeric, year int
);

-- 2. Check the yearly totals after importing the CSV
SELECT year, COUNT(*) AS states, ROUND(SUM(total)/1e9, 1) AS total_billion
FROM state_revenue
GROUP BY year
ORDER BY year;

-- 3. Compare 2019 with 2025 for each state
CREATE TABLE state_growth AS
SELECT a.state,
  ROUND(a.total/1e9, 1) AS total_2019_bn,
  ROUND(b.total/1e9, 1) AS total_2025_bn,
  ROUND(b.total/a.total, 2) AS growth_times,
  ROUND((b.total_tax - a.total_tax)/1e9, 1) AS tax_growth_bn,
  ROUND((b.mdas_revenue - a.mdas_revenue)/1e9, 1) AS mda_growth_bn,
  ROUND(100*(b.mdas_revenue - a.mdas_revenue)/(b.total - a.total), 1) AS mda_share_pct
FROM state_revenue a
JOIN state_revenue b ON a.state = b.state
WHERE a.year = 2019 AND b.year = 2025;
