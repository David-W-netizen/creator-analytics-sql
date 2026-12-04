-- SQLite port of sql/oracle/01_schema.sql
-- Same tables, keys, CHECK constraints, indexes, views and audit triggers.
-- Differences from Oracle: INTEGER PRIMARY KEY replaces sequences + ID triggers,
-- dates are ISO-8601 TEXT, and CURRENT_TIMESTAMP replaces SYSDATE/USER.
PRAGMA foreign_keys = ON;

CREATE TABLE Creator (
    creator_id    INTEGER PRIMARY KEY,
    creator_name  TEXT NOT NULL,
    email         TEXT NOT NULL UNIQUE,
    join_date     TEXT NOT NULL,
    status        TEXT NOT NULL CHECK (status IN ('Active', 'Inactive', 'Pending')),
    date_created  TEXT DEFAULT CURRENT_TIMESTAMP,
    date_modified TEXT
);

CREATE TABLE Platform (
    platform_id   INTEGER PRIMARY KEY,
    platform_name TEXT NOT NULL UNIQUE,
    platform_type TEXT NOT NULL,
    api_base_url  TEXT,
    rate_limit    INTEGER,
    date_created  TEXT DEFAULT CURRENT_TIMESTAMP,
    date_modified TEXT
);

CREATE TABLE Campaign (
    campaign_id   INTEGER PRIMARY KEY,
    campaign_name TEXT NOT NULL,
    start_date    TEXT NOT NULL,
    end_date      TEXT NOT NULL,
    budget        NUMERIC NOT NULL,
    status        TEXT NOT NULL CHECK (status IN ('Planned', 'Active', 'Completed', 'Cancelled')),
    date_created  TEXT DEFAULT CURRENT_TIMESTAMP,
    date_modified TEXT
);

CREATE TABLE Content (
    content_id       INTEGER PRIMARY KEY,
    creator_id       INTEGER NOT NULL REFERENCES Creator(creator_id),
    platform_id      INTEGER NOT NULL REFERENCES Platform(platform_id),
    title            TEXT NOT NULL,
    publish_date     TEXT NOT NULL,
    content_type     TEXT NOT NULL,
    duration_seconds INTEGER,
    date_created     TEXT DEFAULT CURRENT_TIMESTAMP,
    date_modified    TEXT
);

CREATE TABLE Engagement (
    engagement_id INTEGER PRIMARY KEY,
    content_id    INTEGER NOT NULL REFERENCES Content(content_id),
    metric_date   TEXT NOT NULL,
    views         INTEGER NOT NULL,
    likes         INTEGER NOT NULL,
    shares        INTEGER NOT NULL,
    comments      INTEGER NOT NULL,
    date_created  TEXT DEFAULT CURRENT_TIMESTAMP,
    date_modified TEXT
);

CREATE TABLE Revenue (
    revenue_id          INTEGER PRIMARY KEY,
    creator_id          INTEGER NOT NULL REFERENCES Creator(creator_id),
    content_id          INTEGER REFERENCES Content(content_id),
    campaign_id         INTEGER REFERENCES Campaign(campaign_id),
    amount              NUMERIC NOT NULL,
    revenue_date        TEXT NOT NULL,
    revenue_source      TEXT NOT NULL,
    payment_description TEXT,
    date_created        TEXT DEFAULT CURRENT_TIMESTAMP,
    date_modified       TEXT,
    -- business rule 13: revenue must link to content, a campaign, or both
    CHECK (content_id IS NOT NULL OR campaign_id IS NOT NULL)
);

CREATE TABLE Campaign_Content (
    campaign_id  INTEGER NOT NULL REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    content_id   INTEGER NOT NULL REFERENCES Content(content_id) ON DELETE CASCADE,
    date_created TEXT DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (campaign_id, content_id)
);

-- Indexes on foreign keys and common filter columns
CREATE INDEX IDX_Content_creator_id_FK      ON Content(creator_id);
CREATE INDEX IDX_Content_platform_id_FK     ON Content(platform_id);
CREATE INDEX IDX_Content_publish_date       ON Content(publish_date);
CREATE INDEX IDX_Engagement_content_id_FK   ON Engagement(content_id);
CREATE INDEX IDX_Engagement_metric_date     ON Engagement(metric_date);
CREATE INDEX IDX_Revenue_creator_id_FK      ON Revenue(creator_id);
CREATE INDEX IDX_Revenue_content_id_FK      ON Revenue(content_id);
CREATE INDEX IDX_Revenue_campaign_id_FK     ON Revenue(campaign_id);
CREATE INDEX IDX_Revenue_revenue_date       ON Revenue(revenue_date);
CREATE INDEX IDX_Campaign_status            ON Campaign(status);

-- Reporting views (hide audit columns)
CREATE VIEW VW_Creator  AS SELECT creator_id, creator_name, email, join_date, status FROM Creator;
CREATE VIEW VW_Content  AS SELECT content_id, creator_id, platform_id, title, publish_date,
                                  content_type, duration_seconds FROM Content;
CREATE VIEW VW_Revenue  AS SELECT revenue_id, creator_id, content_id, campaign_id, amount,
                                  revenue_date, revenue_source, payment_description FROM Revenue;

-- Audit trigger example (Oracle version has one per table)
CREATE TRIGGER TRG_Revenue_modified AFTER UPDATE ON Revenue
BEGIN
    UPDATE Revenue SET date_modified = CURRENT_TIMESTAMP WHERE revenue_id = NEW.revenue_id;
END;
