-- Nädal 5: Visualiseerimise disain -- roll D, Investor Dashboard
-- Autor: Berent Mere
-- Andmed: UrbanStyle, Supabase (PostgreSQL). Ainult lugemispäringud.

-- 1. KPI-kaardid: kogutulu, kliendid, keskmine ost (kogu periood)
-- COUNT(DISTINCT customer_id) ei loe NULL-e ehk ilma kliendita müüke.
SELECT
  ROUND(SUM(total_price)::numeric, 2) AS kogutulu,
  COUNT(DISTINCT customer_id)         AS kliendid,
  ROUND(AVG(total_price)::numeric, 2) AS keskmine_ost
FROM sales;

-- 2. KPI-kaart: müügitulu kasv 2024 vs 2023
WITH aastad AS (
  SELECT
    SUM(total_price) FILTER (WHERE EXTRACT(YEAR FROM sale_date) = 2023) AS tulu_2023,
    SUM(total_price) FILTER (WHERE EXTRACT(YEAR FROM sale_date) = 2024) AS tulu_2024
  FROM sales
)
SELECT
  ROUND(tulu_2023::numeric, 2) AS tulu_2023,
  ROUND(tulu_2024::numeric, 2) AS tulu_2024,
  ROUND(((tulu_2024 - tulu_2023) / tulu_2023 * 100)::numeric, 1) AS kasv_protsent
FROM aastad;

-- 3. Joondiagramm: müügitulu kuude kaupa 2023-2024
SELECT
  TO_CHAR(sale_date, 'YYYY-MM')       AS kuu,
  ROUND(SUM(total_price)::numeric, 2) AS tulu
FROM sales
WHERE sale_date >= '2023-01-01' AND sale_date < '2025-01-01'
GROUP BY 1
ORDER BY 1;

-- 4. Müügi jaotus müügikoha järgi (store_location on tühi ainult online-müükidel)
SELECT
  COALESCE(store_location, 'Online')  AS myygikoht,
  ROUND(SUM(total_price)::numeric, 2) AS tulu,
  ROUND((SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER ())::numeric, 1) AS osakaal_protsent
FROM sales
GROUP BY 1
ORDER BY tulu DESC;

-- 5. Top 10 toodet müügitulu järgi (Power BI leht "Lk 1")
SELECT
  p.product_name,
  ROUND(SUM(s.total_price)::numeric, 2) AS tulu
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY tulu DESC
LIMIT 10;

-- 6. Andmekvaliteedi kontroll
SELECT
  COUNT(*)                                        AS myyke_kokku,
  COUNT(*) - COUNT(DISTINCT sale_id)              AS duplikaate,
  COUNT(*) FILTER (WHERE customer_id IS NULL)     AS ilma_kliendita,
  COUNT(*) FILTER (WHERE total_price < 0)         AS negatiivne_summa,
  ROUND((SUM(total_price) FILTER (WHERE total_price < 0))::numeric, 2) AS negatiivne_summa_eur,
  COUNT(*) FILTER (WHERE TO_CHAR(sale_date, 'YYYYMM') <> SUBSTRING(invoice_id FROM 5 FOR 6)) AS kuupaev_ei_klapi_arvega
FROM sales;
