# Creator Analytics database (Oracle SQL)

![demo](https://github.com/David-W-netizen/creator-analytics-sql/actions/workflows/demo.yml/badge.svg)

A relational database for a social-media management agency that was tracking its creators in spreadsheets. It brings creators, content, platforms, engagement metrics, campaigns and revenue into one place, enforces the agency's business rules inside the database, and answers questions such as: Who earns the most? Which platforms and campaigns perform best? How is revenue trending?

**Tools:** Oracle 21c XE, SQL, PL/SQL triggers, SQL Developer, Oracle Data Modeler, SQLite (portable demo), Python

## What I built

- **7 tables in third normal form (3NF)**, including a junction table for the many-to-many link between campaigns and content. The design follows [14 business rules](docs/business_rules.md) that I wrote from the requirements.
- **Constraints that keep the data valid:** primary keys, foreign keys, unique and `CHECK` constraints. For example, every revenue row must link to a piece of content, a campaign, or both.
- **6 sequences and 7 triggers.** The triggers fill in the surrogate keys (the junction table uses a composite key instead) and keep the `created_by`, `date_created`, `modified_by` and `date_modified` audit columns up to date.
- **10 indexes** on foreign keys and common filter columns, and **7 views** that hide the audit columns from reporting users.
- **20 queries**, from simple `SELECT`s up to window functions (`RANK`, `ROW_NUMBER`, running totals), CTEs, correlated `EXISTS` and `NOT EXISTS` subqueries, `UNION ALL`, and transactions that are rolled back.

## Data model

```mermaid
erDiagram
    CREATOR   ||--o{ CONTENT          : produces
    PLATFORM  ||--o{ CONTENT          : hosts
    CONTENT   ||--o{ ENGAGEMENT       : "measured by"
    CREATOR   ||--o{ REVENUE          : receives
    CONTENT   |o--o{ REVENUE          : earns
    CAMPAIGN  |o--o{ REVENUE          : generates
    CAMPAIGN  ||--o{ CAMPAIGN_CONTENT : includes
    CONTENT   ||--o{ CAMPAIGN_CONTENT : "featured in"

    CREATOR    { int creator_id PK
                 string creator_name
                 string email UK
                 date join_date
                 string status "Active | Inactive | Pending" }
    PLATFORM   { int platform_id PK
                 string platform_name UK
                 string platform_type
                 int rate_limit }
    CONTENT    { int content_id PK
                 int creator_id FK
                 int platform_id FK
                 string title
                 date publish_date
                 string content_type }
    ENGAGEMENT { int engagement_id PK
                 int content_id FK
                 date metric_date
                 int views
                 int likes
                 int shares
                 int comments }
    CAMPAIGN   { int campaign_id PK
                 string campaign_name
                 date start_date
                 date end_date
                 decimal budget
                 string status }
    REVENUE    { int revenue_id PK
                 int creator_id FK
                 int content_id FK "nullable"
                 int campaign_id FK "nullable"
                 decimal amount
                 date revenue_date
                 string revenue_source }
    CAMPAIGN_CONTENT { int campaign_id PK, FK
                       int content_id PK, FK }
```

## Example queries

**Top 3 creators by total revenue** (window function `RANK() OVER`)

```sql
SELECT creator_id, creator_name, total_revenue
FROM (SELECT cr.creator_id, cr.creator_name, SUM(r.amount) AS total_revenue,
             RANK() OVER (ORDER BY SUM(r.amount) DESC) AS rnk
      FROM Creator cr JOIN Revenue r ON cr.creator_id = r.creator_id
      GROUP BY cr.creator_id, cr.creator_name)
WHERE rnk <= 3;
```

| creator_id | creator_name | total_revenue |
|---|---|---|
| 6 | Frank Black | 500 |
| 2 | Bob Smith | 400 |
| 9 | Ivy Martinez | 350 |

**Monthly revenue with a running total** (an aggregate inside a window: `SUM(SUM(...)) OVER`)

```sql
SELECT TO_CHAR(revenue_date, 'YYYY-MM') AS month,
       SUM(amount) AS monthly_revenue,
       SUM(SUM(amount)) OVER (ORDER BY TO_CHAR(revenue_date, 'YYYY-MM')) AS cumulative_revenue
FROM Revenue
GROUP BY TO_CHAR(revenue_date, 'YYYY-MM')
ORDER BY month;
```

| month | monthly_revenue | cumulative_revenue |
|---|---|---|
| 2024-01 | 370 | 370 |
| 2024-02 | 665 | 1,035 |
| 2024-03 | 60 | 1,095 |
| 2024-04 | 300 | 1,395 |
| 2024-05 | 350 | 1,745 |
| 2024-06 | 400 | 2,145 |
| 2024-08 | 220 | 2,365 |

**Most-viewed content for each creator** (a CTE with `ROW_NUMBER() OVER (PARTITION BY ...)`): see [Q19 in the results](results/query_results.md#q19-advanced--most-viewed-content-per-creator).

All 20 queries and their output are in [`results/query_results.md`](results/query_results.md).

## Run it

**Option A: SQLite, nothing to install but Python**

```bash
git clone https://github.com/David-W-netizen/creator-analytics-sql.git
cd creator-analytics-sql
python scripts/run_sqlite_demo.py     # builds the database, loads the sample data and runs all 20 queries
```

The script translates the Oracle scripts as it goes (date literals, `TO_CHAR`, `FETCH FIRST`) and writes `results/query_results.md`.

**Option B: Oracle 21c XE in SQL Developer or SQL\*Plus**

```sql
@sql/oracle/01_schema.sql      -- drops and recreates the tables, constraints, sequences, triggers, indexes and views
@sql/oracle/02_seed_data.sql   -- 70 sample rows across the 7 tables
@sql/oracle/03_queries.sql     -- the 20 queries
```

## Files

```
sql/oracle/01_schema.sql      tables, constraints, audit columns, views, indexes, sequences and triggers
sql/oracle/02_seed_data.sql   sample data and row-count checks
sql/oracle/03_queries.sql     20 queries (12 core and 8 advanced)
sql/sqlite/schema.sql         the same schema for SQLite
scripts/run_sqlite_demo.py    one-command demo
results/query_results.md      output of every query
docs/business_rules.md        business rules and definitions of every entity and attribute
```

## Background

This was my term project for DBST 651 (Relational Database Systems) in my M.S. program at the University of Maryland Global Campus (Summer 2026). I took it from business rules to a conceptual, logical and physical design, then built and tested it in Oracle. All of the sample data is made up.

---
David Wisnieski · MIT License
