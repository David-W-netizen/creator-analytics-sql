# Requirements: business rules and entity definitions


## Business rules

1.  A Creator may produce zero or many Content pieces.

2.  A Content piece must be produced by only one Creator.

3.  A Platform may host zero or many Content pieces.

4.  A Content piece must be published on only one Platform.

5.  A Content piece may have zero or many Engagement records.

6.  An Engagement record must belong to only one Content piece.

7.  A Creator may receive zero or many Revenue entries.

8.  A Revenue entry must be received by only one Creator.

9.  A Campaign may include zero or many Content pieces.

10. A Content piece may belong to zero or many Campaigns.

11. A Campaign may generate zero or many Revenue entries.

12. A Revenue entry may be linked to zero or one Campaign.

13. A Revenue entry may be linked to zero or one Content piece, but at least one of Campaign or Content must be specified.

14. A Content piece must reference exactly one Creator and one Platform.

## Entities and attributes

Entity Name: Creator  
Entity Description: Store identity and contact information for each content creator managed by the agency.  
Main Attributes of Creator:

creator_id: (Primary Key, surrogate integer) A unique identifier for each creator.

creator_name: (VARCHAR) The full legal or professional name of the creator.

email: (VARCHAR) The primary contact email address.

join_date: (DATE) The date the creator began working with the agency.

status: (VARCHAR) Indicates whether the creator is active, inactive, or pending.

Entity Name: Platform  
Entity Description: Define social media platforms used for content distribution.  
Main Attributes of Platform:

platform_id: (Primary Key, surrogate integer) A unique identifier for the platform.

platform_name: (VARCHAR) The name of the platform (e.g., Instagram, YouTube).

platform_type: (VARCHAR) The category of the platform (e.g., video, photo, short-form).

api_base_url: (VARCHAR) The base endpoint for future API integration.

rate_limit: (INTEGER) The number of API calls allowed per minute.

Entity Name: Content  
Entity Description: Record individual pieces of content produced by creators and published on a specific platform.  
Main Attributes of Content:

content_id: (Primary Key, surrogate integer) A unique identifier for the content piece.

creator_id: (Foreign Key) The ID of the creator who produced the content.

platform_id: (Foreign Key) The ID of the platform where the content was published.

title: (VARCHAR) The title or short description of the content.

publish_date: (DATE) The date the content was published.

content_type: (VARCHAR) The type of content (e.g., video, image, article).

duration_seconds: (INTEGER, nullable) The length of the content in seconds, if applicable; null for static content.

Entity Name: Engagement  
Entity Description: Capture daily audience interaction metrics for each content piece.  
Main Attributes of Engagement:

engagement_id: (Primary Key, surrogate integer) A unique identifier for each measurement record.

content_id: (Foreign Key) The ID of the content piece being measured.

metric_date: (DATE) The date the metrics were recorded.

views: (INTEGER) The number of views or impressions.

likes: (INTEGER) The number of positive reactions.

shares: (INTEGER) The number of times the content was shared.

comments: (INTEGER) The number of user comments.

Entity Name: Revenue  
Entity Description: Track earnings generated from content, campaigns, or creator partnerships.  
Main Attributes of Revenue:

revenue_id: (Primary Key, surrogate integer) A unique identifier for each revenue entry.

creator_id: (Foreign Key) The ID of the creator receiving the payment.

content_id: (Foreign Key, nullable) The ID of the content piece if revenue is directly attributable; null if campaign-based.

campaign_id: (Foreign Key, nullable) The ID of the campaign if revenue is tied to a campaign; null if organic.

amount: (DECIMAL) The monetary value of the revenue.

revenue_date: (DATE) The date the payment was recorded.

revenue_source: (VARCHAR) The source of revenue (ad revenue, sponsorship, affiliate, etc.)

Entity Name: Campaign  
Entity Description: Manage marketing campaigns that may involve multiple creators and content pieces.  
Main Attributes of Campaign:

campaign_id: (Primary Key, surrogate integer) A unique identifier for the campaign.

campaign_name: (VARCHAR) A descriptive name for the campaign.

start_date: (DATE) The launch date of the campaign.

end_date: (DATE) The conclusion date of the campaign.

budget: (DECIMAL) The total allocated budget for the campaign.

status: (VARCHAR) The current state (planned, active, completed, cancelled).

**Relationship and Cardinality Description**

Relationship: produce between Creator and Content  
Cardinality: 1:M between Creator and Content.  
Business rule: A Creator may produce zero or many Content pieces; a Content piece must be produced by only one Creator.

Relationship: publish_on between Platform and Content  
Cardinality: 1:M between Platform and Content.  
Business rule: A Platform may host zero or many Content pieces; a Content piece must be published on only one Platform.

Relationship: record between Content and Engagement  
Cardinality: 1:M between Content and Engagement.  
Business rule: A Content piece may have zero or many Engagement records; an Engagement record must belong to only one Content piece.

Relationship: receive between Creator and Revenue  
Cardinality: 1:M between Creator and Revenue.  
Business rule: A Creator may receive zero or many Revenue entries; a Revenue entry must be received by only one Creator.

Relationship: include between Campaign and Content (resolved via junction table Campaign_Content)  
Cardinality: M:N between Campaign and Content.  
Business rule: A Campaign may include zero or many Content pieces; a Content piece may belong to zero or many Campaigns. This relationship is resolved with a junction table having composite primary key (campaign_id, content_id).

Relationship: generate between Campaign and Revenue  
Cardinality: 0:M between Campaign and Revenue (one campaign may generate many revenue entries, but revenue may have no campaign).  
Business rule: A Campaign may generate zero or many Revenue entries; a Revenue entry may be linked to zero or one Campaign (nullable). Additionally, a Revenue entry may be linked to zero or one Content (nullable), but at least one of campaign or content must be specified.

**Assumptions and Special Considerations**

- Each primary key is an automatically generated number that has no real‑world meaning.

- For Revenue, every entry must be linked to either a Content piece or a Campaign.

- Engagement data is stored as one record per content per day.

- All dollar amounts are in USD.

- The database design follows Third Normal Form with no redundant data.

- Building websites, apps, or connecting to social media APIs is not included in this project.
