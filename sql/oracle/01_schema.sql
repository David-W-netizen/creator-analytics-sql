/*
Project Step #3
*/

SET ECHO ON;

-- ============================================================
-- 1. DROP statements
-- ============================================================

-- Triggers
DROP TRIGGER TRG_Campaign_Content;
DROP TRIGGER TRG_Revenue;
DROP TRIGGER TRG_Engagement;
DROP TRIGGER TRG_Content;
DROP TRIGGER TRG_Platform;
DROP TRIGGER TRG_Creator;

-- Sequences
DROP SEQUENCE SEQ_Campaign_campaign_id;
DROP SEQUENCE SEQ_Revenue_revenue_id;
DROP SEQUENCE SEQ_Engagement_engagement_id;
DROP SEQUENCE SEQ_Content_content_id;
DROP SEQUENCE SEQ_Platform_platform_id;
DROP SEQUENCE SEQ_Creator_creator_id;

-- Views
DROP VIEW VW_Campaign_Content;
DROP VIEW VW_Revenue;
DROP VIEW VW_Engagement;
DROP VIEW VW_Content;
DROP VIEW VW_Platform;
DROP VIEW VW_Creator;

-- Indexes
DROP INDEX IDX_Campaign_status;
DROP INDEX IDX_Revenue_revenue_date;
DROP INDEX IDX_Revenue_campaign_id_FK;
DROP INDEX IDX_Revenue_content_id_FK;
DROP INDEX IDX_Revenue_creator_id_FK;
DROP INDEX IDX_Engagement_metric_date;
DROP INDEX IDX_Engagement_content_id_FK;
DROP INDEX IDX_Content_publish_date;
DROP INDEX IDX_Content_platform_id_FK;
DROP INDEX IDX_Content_creator_id_FK;

-- Tables 
DROP TABLE Campaign_Content CASCADE CONSTRAINTS;
DROP TABLE Engagement CASCADE CONSTRAINTS;
DROP TABLE Revenue CASCADE CONSTRAINTS;
DROP TABLE Content CASCADE CONSTRAINTS;
DROP TABLE Campaign CASCADE CONSTRAINTS;
DROP TABLE Platform CASCADE CONSTRAINTS;
DROP TABLE Creator CASCADE CONSTRAINTS;

-- ============================================================
-- 2. CREATE TABLES 
-- ============================================================

-- Creator
CREATE TABLE Creator (
    creator_id       INTEGER NOT NULL,
    creator_name     VARCHAR2(100) NOT NULL,
    email            VARCHAR2(100) NOT NULL,
    join_date        DATE NOT NULL,
    status           VARCHAR2(10) NOT NULL,
    CONSTRAINT PK_Creator PRIMARY KEY (creator_id),
    CONSTRAINT UQ_Creator_email UNIQUE (email),
    CONSTRAINT CK_Creator_status CHECK (status IN ('Active', 'Inactive', 'Pending'))
);

-- Platform
CREATE TABLE Platform (
    platform_id      INTEGER NOT NULL,
    platform_name    VARCHAR2(50) NOT NULL,
    platform_type    VARCHAR2(20) NOT NULL,
    api_base_url     VARCHAR2(200),
    rate_limit       INTEGER,
    CONSTRAINT PK_Platform PRIMARY KEY (platform_id),
    CONSTRAINT UQ_Platform_name UNIQUE (platform_name)
);

-- Campaign
CREATE TABLE Campaign (
    campaign_id      INTEGER NOT NULL,
    campaign_name    VARCHAR2(100) NOT NULL,
    start_date       DATE NOT NULL,
    end_date         DATE NOT NULL,
    budget           DECIMAL(12,2) NOT NULL,
    status           VARCHAR2(20) NOT NULL,
    CONSTRAINT PK_Campaign PRIMARY KEY (campaign_id),
    CONSTRAINT CK_Campaign_status CHECK (status IN ('Planned', 'Active', 'Completed', 'Cancelled'))
);

-- Content
CREATE TABLE Content (
    content_id       INTEGER NOT NULL,
    creator_id       INTEGER NOT NULL,
    platform_id      INTEGER NOT NULL,
    title            VARCHAR2(200) NOT NULL,
    publish_date     DATE NOT NULL,
    content_type     VARCHAR2(30) NOT NULL,
    duration_seconds INTEGER,
    CONSTRAINT PK_Content PRIMARY KEY (content_id),
    CONSTRAINT FK_Content_Creator FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
    CONSTRAINT FK_Content_Platform FOREIGN KEY (platform_id) REFERENCES Platform(platform_id)
);

-- Engagement
CREATE TABLE Engagement (
    engagement_id    INTEGER NOT NULL,
    content_id       INTEGER NOT NULL,
    metric_date      DATE NOT NULL,
    views            INTEGER NOT NULL,
    likes            INTEGER NOT NULL,
    shares           INTEGER NOT NULL,
    comments         INTEGER NOT NULL,
    CONSTRAINT PK_Engagement PRIMARY KEY (engagement_id),
    CONSTRAINT FK_Engagement_Content FOREIGN KEY (content_id) REFERENCES Content(content_id)
);

-- Revenue
CREATE TABLE Revenue (
    revenue_id        INTEGER NOT NULL,
    creator_id        INTEGER NOT NULL,
    content_id        INTEGER,
    campaign_id       INTEGER,
    amount            DECIMAL(12,2) NOT NULL,
    revenue_date      DATE NOT NULL,
    revenue_source    VARCHAR2(30) NOT NULL,
    payment_description VARCHAR2(200),
    CONSTRAINT PK_Revenue PRIMARY KEY (revenue_id),
    CONSTRAINT FK_Revenue_Creator FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
    CONSTRAINT FK_Revenue_Content FOREIGN KEY (content_id) REFERENCES Content(content_id),
    CONSTRAINT FK_Revenue_Campaign FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id),
    CONSTRAINT CK_Revenue_Source CHECK (content_id IS NOT NULL OR campaign_id IS NOT NULL)
);

-- Campaign_Content (junction table)
CREATE TABLE Campaign_Content (
    campaign_id      INTEGER NOT NULL,
    content_id       INTEGER NOT NULL,
    CONSTRAINT PK_Campaign_Content PRIMARY KEY (campaign_id, content_id),
    CONSTRAINT FK_CC_Campaign FOREIGN KEY (campaign_id) REFERENCES Campaign(campaign_id) ON DELETE CASCADE,
    CONSTRAINT FK_CC_Content   FOREIGN KEY (content_id)   REFERENCES Content(content_id)   ON DELETE CASCADE
);

-- ============================================================
-- 3. ALTER TABLE 
-- ============================================================

ALTER TABLE Creator ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

ALTER TABLE Platform ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

ALTER TABLE Campaign ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

ALTER TABLE Content ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

ALTER TABLE Engagement ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

ALTER TABLE Revenue ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

ALTER TABLE Campaign_Content ADD (
    created_by      VARCHAR2(30),
    date_created    DATE,
    modified_by     VARCHAR2(30),
    date_modified   DATE
);

-- ============================================================
-- 4. CREATE VIEWS 
-- ============================================================

/*
Business purpose:
VW_Creator provides basic creator identity data (without audit columns)
for client-facing reports and internal dashboards.
*/
CREATE OR REPLACE VIEW VW_Creator AS
SELECT creator_id, creator_name, email, join_date, status
FROM Creator;

/*
Business purpose:
VW_Platform supplies platform reference data without audit columns 
for content management and reporting.
*/
CREATE OR REPLACE VIEW VW_Platform AS
SELECT platform_id, platform_name, platform_type, api_base_url, rate_limit
FROM Platform;

/*
Business purpose:
VW_Campaign presents campaign details for campaignperformance monitoring
and budget tracking.
*/
CREATE OR REPLACE VIEW VW_Campaign AS
SELECT campaign_id, campaign_name, start_date, end_date, budget, status
FROM Campaign;

/*
Business purpose:
VW_Content exposes content metadata without audit columnsto quickly
lookup creator and platform associations.
*/
CREATE OR REPLACE VIEW VW_Content AS
SELECT content_id, creator_id, platform_id, title, publish_date,
       content_type, duration_seconds
FROM Content;

/*
Business purpose:
VW_Engagement provides daily engagement metrics without audit columns for 
trend analysis and performance reporting.
*/
CREATE OR REPLACE VIEW VW_Engagement AS
SELECT engagement_id, content_id, metric_date, views, likes, shares, comments
FROM Engagement;

/*
Business purpose:
VW_Revenue shows revenue data without audit columns, supporting financial
analysis and creator payment calculations.
*/
CREATE OR REPLACE VIEW VW_Revenue AS
SELECT revenue_id, creator_id, content_id, campaign_id, amount,
       revenue_date, revenue_source, payment_description
FROM Revenue;

/*
Business purpose:
VW_Campaign_Content reveals the many-to-many relationship between campaigns
and content pieces to analyse campaign composition.
*/
CREATE OR REPLACE VIEW VW_Campaign_Content AS
SELECT campaign_id, content_id
FROM Campaign_Content;

-- ============================================================
-- 5. CREATE INDEXES
-- ============================================================

-- Foreign key indexes
CREATE INDEX IDX_Content_creator_id_FK  ON Content(creator_id);
CREATE INDEX IDX_Content_platform_id_FK ON Content(platform_id);
CREATE INDEX IDX_Engagement_content_id_FK ON Engagement(content_id);
CREATE INDEX IDX_Revenue_creator_id_FK  ON Revenue(creator_id);
CREATE INDEX IDX_Revenue_content_id_FK  ON Revenue(content_id);
CREATE INDEX IDX_Revenue_campaign_id_FK ON Revenue(campaign_id);

-- Frequently queried columns
CREATE INDEX IDX_Content_publish_date ON Content(publish_date);
CREATE INDEX IDX_Engagement_metric_date ON Engagement(metric_date);
CREATE INDEX IDX_Revenue_revenue_date ON Revenue(revenue_date);
CREATE INDEX IDX_Campaign_status ON Campaign(status);

-- ============================================================
-- 6. CREATE SEQUENCES
-- ============================================================

CREATE SEQUENCE SEQ_Creator_creator_id     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_Platform_platform_id   START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_Campaign_campaign_id   START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_Content_content_id     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_Engagement_engagement_id START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_Revenue_revenue_id     START WITH 1 INCREMENT BY 1 NOCACHE;

-- ============================================================
-- 7. CREATE TRIGGERS
-- ============================================================

/*
Business purpose:
TRG_Creator automatically assigns a surrogate key (creator_id) and populates
audit columns (created_by, date_created, modified_by, date_modified)
on INSERT and UPDATE, ensuring data lineage and accountability.
*/
CREATE OR REPLACE TRIGGER TRG_Creator
BEFORE INSERT OR UPDATE ON Creator
FOR EACH ROW
BEGIN
    IF :NEW.creator_id IS NULL THEN
        :NEW.creator_id := SEQ_Creator_creator_id.NEXTVAL;
    END IF;
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

/*
Business purpose:
TRG_Platform populates the surrogate key and audit columns for the Platform 
table.
*/
CREATE OR REPLACE TRIGGER TRG_Platform
BEFORE INSERT OR UPDATE ON Platform
FOR EACH ROW
BEGIN
    IF :NEW.platform_id IS NULL THEN
        :NEW.platform_id := SEQ_Platform_platform_id.NEXTVAL;
    END IF;
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

/*
Business purpose:
TRG_Campaign supplies the surrogate key and audit columns for the Campaign 
table.
*/
CREATE OR REPLACE TRIGGER TRG_Campaign
BEFORE INSERT OR UPDATE ON Campaign
FOR EACH ROW
BEGIN
    IF :NEW.campaign_id IS NULL THEN
        :NEW.campaign_id := SEQ_Campaign_campaign_id.NEXTVAL;
    END IF;
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

/*
Business purpose:
TRG_Content handles surrogate key generation and audit column maintenance
for the Content table.
*/
CREATE OR REPLACE TRIGGER TRG_Content
BEFORE INSERT OR UPDATE ON Content
FOR EACH ROW
BEGIN
    IF :NEW.content_id IS NULL THEN
        :NEW.content_id := SEQ_Content_content_id.NEXTVAL;
    END IF;
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

/*
Business purpose:
TRG_Engagement populates the surrogate key and audit columns for the
Engagement table.
*/
CREATE OR REPLACE TRIGGER TRG_Engagement
BEFORE INSERT OR UPDATE ON Engagement
FOR EACH ROW
BEGIN
    IF :NEW.engagement_id IS NULL THEN
        :NEW.engagement_id := SEQ_Engagement_engagement_id.NEXTVAL;
    END IF;
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

/*
Business purpose:
TRG_Revenue ensures the surrogate key and audit columns are automatically filled
for the Revenue table.
*/
CREATE OR REPLACE TRIGGER TRG_Revenue
BEFORE INSERT OR UPDATE ON Revenue
FOR EACH ROW
BEGIN
    IF :NEW.revenue_id IS NULL THEN
        :NEW.revenue_id := SEQ_Revenue_revenue_id.NEXTVAL;
    END IF;
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

/*
Business purpose:
TRG_Campaign_Content automatically populates audit columns for the junction 
table, tracking who and when associations are created or modified.
*/
CREATE OR REPLACE TRIGGER TRG_Campaign_Content
BEFORE INSERT OR UPDATE ON Campaign_Content
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        IF :NEW.created_by IS NULL THEN :NEW.created_by := USER; END IF;
        IF :NEW.date_created IS NULL THEN :NEW.date_created := SYSDATE; END IF;
    END IF;
    IF INSERTING OR UPDATING THEN
        :NEW.modified_by := USER;
        :NEW.date_modified := SYSDATE;
    END IF;
END;
/

-- ============================================================
-- 8. DATA DICTIONARY / CATALOG QUERIES
-- ============================================================

-- List all tables
SELECT TABLE_NAME FROM USER_TABLES ORDER BY TABLE_NAME;

-- List all objects with status and timestamps
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS, CREATED, LAST_DDL_TIME
FROM USER_OBJECTS
WHERE OBJECT_TYPE IN ('TABLE', 'VIEW', 'INDEX', 'SEQUENCE', 'TRIGGER')
ORDER BY OBJECT_TYPE, OBJECT_NAME;

-- ============================================================
-- END OF SCRIPT
-- ============================================================