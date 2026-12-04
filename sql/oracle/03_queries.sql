-- ============================================================
-- 20 SQL QUERIES (12 Basic + 8 Advanced)
-- ============================================================

-- Q1: Select all columns and all rows from one table
SELECT * FROM Creator;

-- Q2: Select five columns and all rows from one table
SELECT platform_id, platform_name, platform_type, api_base_url, rate_limit
FROM Platform;

-- Q3: Select all columns from all rows from one view
SELECT * FROM VW_Content;

-- Q4: Join 2 tables, select all columns, avoid Cartesian product
SELECT c.*, cr.creator_name
FROM Content c
JOIN Creator cr ON c.creator_id = cr.creator_id;

-- Q5: Order data retrieved from one table
SELECT campaign_id, campaign_name, budget, status
FROM Campaign
ORDER BY budget DESC;

-- Q6: Join 3 tables, select 5 columns, limit to 10 rows
SELECT c.title, p.platform_name, e.views, e.likes, e.metric_date
FROM Content c
JOIN Platform p ON c.platform_id = p.platform_id
JOIN Engagement e ON c.content_id = e.content_id
ORDER BY e.views DESC
FETCH FIRST 10 ROWS ONLY;

-- Q7: Select distinct rows using joins on 3 tables
SELECT DISTINCT cr.creator_id, cr.creator_name
FROM Creator cr
JOIN Content c ON cr.creator_id = c.creator_id
JOIN Engagement e ON c.content_id = e.content_id
WHERE e.likes > 100;

-- Q8: GROUP BY and HAVING – platforms with more than 2,500 total views
SELECT p.platform_name, SUM(e.views) AS total_views
FROM Platform p
JOIN Content c ON p.platform_id = c.platform_id
JOIN Engagement e ON c.content_id = e.content_id
GROUP BY p.platform_name
HAVING SUM(e.views) > 2500
ORDER BY total_views DESC;

-- Q9: Use IN clause
SELECT creator_id, creator_name, email
FROM Creator
WHERE creator_id IN (SELECT DISTINCT creator_id FROM Content)
AND status = 'Active';

-- Q10: Length of one column
SELECT content_id, title, LENGTH(title) AS title_length
FROM Content;

-- Q11: Delete one record with ROLLBACK
-- Before
SELECT * FROM Campaign WHERE campaign_id = 5;
DELETE FROM Campaign WHERE campaign_id = 5;
-- After
SELECT * FROM Campaign WHERE campaign_id = 5;
ROLLBACK;
-- Verify restored
SELECT * FROM Campaign WHERE campaign_id = 5;

-- Q12: Update one record with ROLLBACK
-- Before
SELECT * FROM Creator WHERE creator_id = 4;
UPDATE Creator SET status = 'Active' WHERE creator_id = 4;
-- After
SELECT * FROM Creator WHERE creator_id = 4;
ROLLBACK;
-- Verify restored
SELECT * FROM Creator WHERE creator_id = 4;

-- Q13: Advanced – Top 3 creators by total revenue
SELECT creator_id, creator_name, total_revenue
FROM (
    SELECT cr.creator_id, cr.creator_name, SUM(r.amount) AS total_revenue,
           RANK() OVER (ORDER BY SUM(r.amount) DESC) AS rnk
    FROM Creator cr
    JOIN Revenue r ON cr.creator_id = r.creator_id
    GROUP BY cr.creator_id, cr.creator_name
)
WHERE rnk <= 3;

-- Q14: Advanced – Campaigns with average views > 1000
SELECT ca.campaign_name, AVG(e.views) AS avg_views
FROM Campaign ca
JOIN Campaign_Content cc ON ca.campaign_id = cc.campaign_id
JOIN Content c ON cc.content_id = c.content_id
JOIN Engagement e ON c.content_id = e.content_id
GROUP BY ca.campaign_name
HAVING AVG(e.views) > 1000;

-- Q15: Advanced – Total revenue per platform from content
SELECT p.platform_name, SUM(r.amount) AS total_revenue
FROM Platform p
JOIN Content c ON p.platform_id = c.platform_id
JOIN Revenue r ON c.content_id = r.content_id
GROUP BY p.platform_name
ORDER BY total_revenue DESC;

-- Q16: Advanced – Creators with revenue but no engagement
SELECT cr.creator_id, cr.creator_name
FROM Creator cr
WHERE EXISTS (SELECT 1 FROM Revenue r WHERE r.creator_id = cr.creator_id)
AND NOT EXISTS (
    SELECT 1 FROM Content c JOIN Engagement e ON c.content_id = e.content_id
    WHERE c.creator_id = cr.creator_id
);

-- Q17: Advanced – Monthly revenue with running total
SELECT TO_CHAR(revenue_date, 'YYYY-MM') AS month,
       SUM(amount) AS monthly_revenue,
       SUM(SUM(amount)) OVER (ORDER BY TO_CHAR(revenue_date, 'YYYY-MM')) AS cumulative_revenue
FROM Revenue
GROUP BY TO_CHAR(revenue_date, 'YYYY-MM')
ORDER BY month;

-- Q18: Advanced – Content in campaigns with above-average views
SELECT c.title, e.views, e.likes
FROM Content c
JOIN Engagement e ON c.content_id = e.content_id
WHERE c.content_id IN (SELECT content_id FROM Campaign_Content)
AND e.views > (SELECT AVG(views) FROM Engagement);

-- Q19: Advanced – Most viewed content per creator
WITH ranked AS (
    SELECT cr.creator_name, c.title, e.views,
           ROW_NUMBER() OVER (PARTITION BY cr.creator_id ORDER BY e.views DESC) AS rn
    FROM Creator cr
    JOIN Content c ON cr.creator_id = c.creator_id
    JOIN Engagement e ON c.content_id = e.content_id
)
SELECT creator_name, title, views
FROM ranked
WHERE rn = 1;

-- Q20: Advanced – Revenue by content and campaign side-by-side
SELECT 'Content' AS revenue_type, c.title AS source_name, SUM(r.amount) AS total
FROM Revenue r
JOIN Content c ON r.content_id = c.content_id
WHERE r.content_id IS NOT NULL
GROUP BY c.title
UNION ALL
SELECT 'Campaign', ca.campaign_name, SUM(r.amount)
FROM Revenue r
JOIN Campaign ca ON r.campaign_id = ca.campaign_id
WHERE r.campaign_id IS NOT NULL
GROUP BY ca.campaign_name
ORDER BY total DESC;

-- ============================================================
-- END OF SCRIPT
-- ============================================================