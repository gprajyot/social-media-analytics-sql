# Social Media Analytics | SQL & GenAI

## Project overview

This project uses SQL to study user activity, post engagement, hashtags and follower relationships in a sample social media database. The objective is to answer questions that could help a marketing team understand how users interact with a platform.

## Live Interactive Dashboard

Explore social media engagement, user activity,
hashtag performance and influencer analysis
through an interactive dashboard.

[View Live Dashboard](https://gprajyot.github.io/social-media-analytics-sql/dashboard/)

## Tools and dataset

- MySQL / MySQL Workbench
- Generative AI for SQL assistance, review and dashboard development
- HTML, CSS and JavaScript for interactive visualization
- 7 tables with 1,000 records each (7,000 records in total)

| Table | Purpose |
| --- | --- |
| users | User profiles and countries |
| posts | Content published by users |
| comments | Comments on posts |
| likes | Likes on posts |
| followers | Follower relationships |
| hashtags | Hashtag information |
| post_hashtags | Links between posts and hashtags |

## Project structure

```text
social-media-analytics-sql/
├── dataset/
│   └── social_media_analytics_dataset.sql
├── sql/
│   ├── 01_database_exploration.sql
│   ├── 02_business_analysis.sql
│   └── 03_advanced_analysis.sql
├── dashboard/
│   └── index.html
├── images/
│   ├── database_erd.png
│   └── dashboard_preview.png
├── documentation/
│   ├── findings.md
│   └── genai_reflection.md
└── README.md
```


## Database schema

The database consists of seven interconnected tables
that store user information, posts, likes, comments,
follower relationships and hashtags.

![Database ER Diagram](images/database_erd.png)

## Interactive dashboard

![Dashboard preview](images/dashboard_preview.png)

The AI-assisted dashboard presents social media activity and engagement through KPI cards, monthly trends, a posting activity heatmap, active user rankings, popular posts, hashtag performance, country comparisons and influencer rankings. It includes date and hashtag category filters and dynamic insights.

[View dashboard source](dashboard/index.html)

To use the dashboard locally, open `dashboard/index.html` in a browser. The dashboard uses embedded dataset records and JavaScript calculations rather than a live MySQL connection. No backend server is required. A live GitHub Pages link can be added after deployment.

Date filters select posts by creation month; likes and comments are counted on the selected posts. Follower statistics cover the full dataset. Dashboard metrics and SQL results should be compared using equivalent filters and definitions.

## Business questions

1. Who are the top 10 active users based on posts and comments?
2. Which posts receive the most likes?
3. Which countries have the highest average likes per post?
4. Which hashtags appear in more than 20 posts?
5. Who are the top influencers based on follower count?
6. Which users follow others but never like or comment?
7. Which hashtags receive the most engagement?
8. What are the busiest posting hours and weekdays?
9. Which users have no posts, likes or comments?
10. Which countries have the most users with at least one follower?

The bonus analysis covers engagement per post, mutual followers, hashtags used by the top five influencers and a country-wise engagement leaderboard.

## Selected findings

- 47 users have no posts, likes or comments.
- 85 users follow others but have never liked or commented.
- Tuesday has the highest posting volume (153 posts).
- No hashtag meets the specified threshold of more than 20 posts.

See [findings](documentation/findings.md) for interpretation and validation details. These results describe the supplied dataset, not a live social media platform.

## How to run

1. Open MySQL Workbench and connect to a MySQL server.
2. Run `dataset/social_media_analytics_dataset.sql` once in a fresh database environment.
3. Run the three files in `sql/` in numerical order.
4. Review the result grids for each query.

The dataset script inserts fixed primary keys, so running it again against populated tables may cause duplicate-key errors.

## SQL concepts used

Joins, self joins, aggregate functions, GROUP BY, HAVING, subqueries, EXISTS, NOT EXISTS, date functions and NULL handling.

## Dataset credit

The supplied dataset was authored by Devdatta Supnekar and provided with the SQL + GenAI mini-project instructions. Redistribution permission has not been established. Confirm permission before publishing the dataset; otherwise do not publish the dataset or dashboard containing embedded records without permission. Obtain the dataset from the original provider.

## Validation

The revised queries were checked against the supplied records using SQLite with adaptations for MySQL date functions and division. Native MySQL execution is still required to confirm compatibility and results. The dashboard has not yet been fully tested in a browser or reconciled with native MySQL results. No claim of production deployment is made.
