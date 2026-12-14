# Analysis findings

| Metric | Result |
| --- | --- |
| Most active user | whitney74 (9 posts and comments combined) |
| Maximum likes on a post | 6 |
| Highest average likes per post by country | Mexico (3.00) |
| Highest follower count | 6 |
| Users following others without likes or comments | 85 |
| Inactive users | 47 |
| Busiest posting hour | 05:00–05:59 (54 posts) |
| Busiest posting day | Tuesday (153 posts) |
| Hashtags used in more than 20 posts | 0 |
| Highest country engagement | Russian Federation (32 likes and comments) |
| Mutual follower pairs | 1 |

## Interpretation

- Inactive users and users who follow others without reacting could be explored as separate re-engagement groups. These groups can overlap.
- Posting volume alone does not establish the best time to post. Compare engagement by posting time before making scheduling decisions.
- The hashtag threshold returns no rows. A lower threshold could be explored separately, without changing the original business question.
- Country averages may be affected by small post counts. Check sample sizes before comparing markets.
- Engagement is measured using likes and comments received by posts. It is not an impression-based engagement rate.

## Validation notes

Results were calculated from the provided dataset using SQLite-compatible versions of the SQL queries. MySQL-specific functions were adapted for the check. Run the original MySQL scripts to confirm results before publishing. Rankings with tied values may appear in a different order.
