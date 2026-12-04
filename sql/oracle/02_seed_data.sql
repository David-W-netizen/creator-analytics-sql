-- ============================================================
-- DML and 20 Queries
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 50

-- ============================================================
-- DATA MANIPULATION LANGUAGE (DML) – SAMPLE DATA
-- ============================================================

-- ============================================================
-- INSERT INTO Creator
-- ============================================================
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Alice Johnson', 'alice.j@example.com', DATE '2023-01-15', 'Active');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Bob Smith', 'bob.s@example.com', DATE '2023-02-20', 'Active');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Carol White', 'carol.w@example.com', DATE '2023-03-10', 'Active');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('David Brown', 'david.b@example.com', DATE '2023-04-05', 'Pending');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Eva Green', 'eva.g@example.com', DATE '2023-05-12', 'Active');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Frank Black', 'frank.b@example.com', DATE '2023-06-18', 'Inactive');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Grace Lee', 'grace.l@example.com', DATE '2023-07-22', 'Active');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Henry Taylor', 'henry.t@example.com', DATE '2023-08-30', 'Active');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Ivy Martinez', 'ivy.m@example.com', DATE '2023-09-14', 'Pending');
INSERT INTO Creator (creator_name, email, join_date, status)
VALUES ('Jack Wilson', 'jack.w@example.com', DATE '2023-10-01', 'Active');
COMMIT;

-- ============================================================
-- INSERT INTO Platform
-- ============================================================
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('YouTube', 'Video', 'https://api.youtube.com/v3', 10000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Instagram', 'Photo', 'https://api.instagram.com/v1', 5000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('TikTok', 'Short-form', 'https://api.tiktok.com/v2', 8000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Facebook', 'Mixed', 'https://graph.facebook.com/v18', 6000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Twitter', 'Short-form', 'https://api.twitter.com/v2', 3000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('LinkedIn', 'Professional', 'https://api.linkedin.com/v2', 4000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Snapchat', 'Short-form', 'https://api.snapchat.com/v1', 2000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Pinterest', 'Photo', 'https://api.pinterest.com/v3', 3500);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Twitch', 'Video', 'https://api.twitch.tv/helix', 7000);
INSERT INTO Platform (platform_name, platform_type, api_base_url, rate_limit)
VALUES ('Reddit', 'Mixed', 'https://oauth.reddit.com', 2500);
COMMIT;

-- ============================================================
-- INSERT INTO Campaign
-- ============================================================
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Summer Sale Push', DATE '2024-06-01', DATE '2024-06-30', 5000.00, 'Completed');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Holiday Special', DATE '2024-12-01', DATE '2024-12-31', 8000.00, 'Planned');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('New Year Momentum', DATE '2025-01-01', DATE '2025-02-15', 7000.00, 'Active');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Spring Fling', DATE '2024-03-15', DATE '2024-04-30', 3000.00, 'Completed');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Fall Launch', DATE '2024-09-01', DATE '2024-10-15', 6000.00, 'Cancelled');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Tech Week', DATE '2025-04-01', DATE '2025-04-07', 2000.00, 'Planned');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Back to School', DATE '2024-08-01', DATE '2024-08-31', 4500.00, 'Completed');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Black Friday', DATE '2024-11-25', DATE '2024-11-30', 10000.00, 'Planned');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Healthy Living', DATE '2024-05-01', DATE '2024-05-31', 3500.00, 'Completed');
INSERT INTO Campaign (campaign_name, start_date, end_date, budget, status)
VALUES ('Gaming Marathon', DATE '2025-03-01', DATE '2025-03-10', 4000.00, 'Active');
COMMIT;

-- ============================================================
-- INSERT INTO Content
-- ============================================================
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (1, 1, 'Top 10 Gadgets', DATE '2024-01-10', 'Video', 600);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (2, 2, 'Travel Photo Diary', DATE '2024-01-15', 'Image', NULL);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (3, 3, 'Dance Challenge', DATE '2024-01-20', 'Video', 45);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (4, 4, 'Product Review', DATE '2024-02-01', 'Article', NULL);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (5, 5, 'Tweet Thread on AI', DATE '2024-02-05', 'Short-text', NULL);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (6, 6, 'Career Advice Webinar', DATE '2024-02-10', 'Video', 1800);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (7, 7, 'Behind the Scenes Snap', DATE '2024-02-15', 'Image', NULL);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (8, 8, 'DIY Home Decor', DATE '2024-02-20', 'Image', NULL);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (9, 9, 'Gaming Highlights', DATE '2024-02-25', 'Video', 1200);
INSERT INTO Content (creator_id, platform_id, title, publish_date, content_type, duration_seconds)
VALUES (10, 10, 'Ask Me Anything', DATE '2024-03-01', 'Mixed', NULL);
COMMIT;

-- ============================================================
-- INSERT INTO Engagement
-- ============================================================
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (1, DATE '2024-01-11', 1500, 300, 50, 20);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (2, DATE '2024-01-16', 800, 200, 30, 10);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (3, DATE '2024-01-21', 5000, 1000, 200, 150);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (4, DATE '2024-02-02', 1200, 150, 40, 60);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (5, DATE '2024-02-06', 3000, 400, 100, 80);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (6, DATE '2024-02-11', 600, 80, 15, 5);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (7, DATE '2024-02-16', 2500, 500, 120, 90);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (8, DATE '2024-02-21', 900, 120, 25, 15);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (9, DATE '2024-02-26', 7000, 1500, 350, 200);
INSERT INTO Engagement (content_id, metric_date, views, likes, shares, comments)
VALUES (10, DATE '2024-03-02', 400, 60, 10, 5);
COMMIT;

-- ============================================================
-- INSERT INTO Revenue
-- ============================================================
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (1, 1, NULL, 250.00, DATE '2024-01-12', 'Ad Revenue', 'YouTube ad share');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (2, NULL, 1, 400.00, DATE '2024-06-05', 'Sponsorship', 'Summer campaign sponsorship');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (3, 3, NULL, 120.00, DATE '2024-01-22', 'Ad Revenue', 'TikTok creator fund');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (4, NULL, 4, 300.00, DATE '2024-04-10', 'Affiliate', 'Spring Fling product links');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (5, 5, NULL, 75.00, DATE '2024-02-07', 'Ad Revenue', 'Twitter tip jar');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (6, 6, NULL, 500.00, DATE '2024-02-12', 'Sponsorship', 'Webinar partnership');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (7, NULL, 7, 220.00, DATE '2024-08-10', 'Affiliate', 'Back to School campaign');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (8, 8, NULL, 90.00, DATE '2024-02-22', 'Ad Revenue', 'Pinterest ad revenue');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (9, NULL, 9, 350.00, DATE '2024-05-10', 'Sponsorship', 'Healthy Living brand deal');
INSERT INTO Revenue (creator_id, content_id, campaign_id, amount, revenue_date, revenue_source, payment_description)
VALUES (10, 10, NULL, 60.00, DATE '2024-03-03', 'Ad Revenue', 'Reddit awards');
COMMIT;

-- ============================================================
-- INSERT INTO Campaign_Content
-- ============================================================
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (1, 2);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (1, 3);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (2, 5);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (3, 1);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (3, 9);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (4, 4);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (7, 7);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (7, 8);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (9, 6);
INSERT INTO Campaign_Content (campaign_id, content_id) VALUES (10, 10);
COMMIT;

-- ============================================================
-- VERIFICATION – Row Counts
-- ============================================================
SELECT 'Creator' AS Table_Name, COUNT(*) AS Row_Count FROM Creator
UNION ALL
SELECT 'Platform', COUNT(*) FROM Platform
UNION ALL
SELECT 'Campaign', COUNT(*) FROM Campaign
UNION ALL
SELECT 'Content', COUNT(*) FROM Content
UNION ALL
SELECT 'Engagement', COUNT(*) FROM Engagement
UNION ALL
SELECT 'Revenue', COUNT(*) FROM Revenue
UNION ALL
SELECT 'Campaign_Content', COUNT(*) FROM Campaign_Content;

