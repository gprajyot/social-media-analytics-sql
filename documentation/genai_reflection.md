# GenAI assistance

GenAI was used during the portfolio review to check the original SQL queries and identify logical issues.

The main changes were:

- Calculating average likes per post using counts rather than averaging like IDs.
- Including posts with zero likes in the country average.
- Removing an unnecessary join from the influencer query.
- Handling division by zero when calculating engagement per post.
- Correcting the mutual follower query to check both directions of a follower relationship.

The original query structure was retained where possible. AI suggestions still need to be checked against the database schema and actual query results.

## Dashboard development

Generative AI was also used to generate an interactive HTML dashboard based on the supplied social media dataset. It uses HTML, CSS and JavaScript to display activity trends, engagement, hashtags, country comparisons and follower statistics.

The dashboard includes interactive filters, KPI cards, charts and dynamic insights. It uses embedded data rather than a live connection to MySQL.

## Validation and limitations

AI-generated queries, calculations and insights should be checked against the original dataset. Native MySQL execution and browser-based dashboard testing are still required. The dashboard and SQL results should be compared using the same metric definitions and filters.

The dashboard is an AI-assisted visualization of the sample dataset, not a production analytics system. Dataset redistribution permission must be confirmed before public hosting.
