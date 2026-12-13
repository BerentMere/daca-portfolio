-- Nädal 4: SQL agregatsioon -- roll A, müügi koondandmed
-- Autor: Berent Mere
-- Andmed: UrbanStyle, tabelid sales ja products (Supabase)

-- 1. Müük kuude kaupa 2024 (GROUP BY)
SELECT
  DATE_TRUNC('month', sale_date) AS kuu,
  COUNT(sale_id) AS tellimuste_arv,
  SUM(total_price) AS kogukäive,
  ROUND(AVG(total_price), 2) AS keskmine_tellimus
FROM sales
WHERE sale_date >= DATE '2024-01-01'
  AND sale_date <  DATE '2025-01-01'
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY kuu;

-- 2. Müük kategooriate kaupa 2024 (JOIN + GROUP BY + HAVING)
SELECT
    p.category AS kategooria,
    COUNT(DISTINCT p.product_id) AS toodete_arv,
    SUM(s.total_price) AS kogumüük,
    ROUND(AVG(p.retail_price), 2) AS keskmine_hind
FROM sales AS s
JOIN products AS p
    ON s.product_id = p.product_id
WHERE s.sale_date >= DATE '2024-01-01'
  AND s.sale_date <  DATE '2025-01-01'
GROUP BY p.category
HAVING SUM(s.total_price) > 1000
ORDER BY kogumüük DESC;

-- 3. Muutus võrreldes eelmise kuuga (CTE + LAG)
WITH kuu_myyk AS (
  SELECT
    DATE_TRUNC('month', sale_date) AS kuu,
    SUM(total_price) AS käive
  FROM sales
  WHERE sale_date >= DATE '2024-01-01'
    AND sale_date <  DATE '2025-01-01'
  GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT
  kuu,
  käive,
  LAG(käive) OVER (ORDER BY kuu) AS eelmine_kuu,
  käive - LAG(käive) OVER (ORDER BY kuu) AS muutus
FROM kuu_myyk
ORDER BY kuu;

-- 4. Kuust kuusse kasvu protsent (kaks CTE-d + LAG)
WITH kuu_myyk AS (
    SELECT
        DATE_TRUNC('month', sale_date)::date AS kuu,
        SUM(total_price) AS kaive
    FROM sales
    WHERE sale_date >= DATE '2024-01-01'
      AND sale_date <  DATE '2025-01-01'
    GROUP BY DATE_TRUNC('month', sale_date)::date
),
kuu_vordlus AS (
    SELECT
        kuu,
        kaive,
        LAG(kaive) OVER (ORDER BY kuu) AS eelmise_kuu_kaive
    FROM kuu_myyk
)
SELECT
    kuu,
    kaive,
    eelmise_kuu_kaive,
    kaive - eelmise_kuu_kaive AS muutus,
    ROUND(
        100.0 * (kaive - eelmise_kuu_kaive)
        / NULLIF(eelmise_kuu_kaive, 0),
        1
    ) AS kasvu_protsent
FROM kuu_vordlus
ORDER BY kuu;
