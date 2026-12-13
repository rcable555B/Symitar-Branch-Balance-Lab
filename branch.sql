-- Synthetic balances in thousands of dollars. No persistent writes.
WITH balances AS (
 SELECT * FROM (VALUES
 ('Loans','North',1200,1340),('Loans','Central',1800,1740),('Loans','West',900,920),
 ('Shares','North',2100,2050),('Shares','Central',3200,3320),('Shares','West',1700,1590)
 ) AS v(portfolio,branch,prior_k,yesterday_k)
)
SELECT portfolio,branch,(yesterday_k-prior_k)*1000 AS change_usd,
 SUM((yesterday_k-prior_k)*1000) OVER(PARTITION BY portfolio) AS net_change_usd
FROM balances
ORDER BY portfolio,ABS(yesterday_k-prior_k) DESC,branch;
