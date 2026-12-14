use Social_Media;

-- Bonus challenges

-- Challenges 1

-- Calculate engagement rate = (likes + comments) / posts

select u.username,
(count(distinct l.like_id)+ count(distinct c.comment_id))/nullif(count(distinct p.post_id), 0) as engagement_rate
from users u left join posts p
on u.user_id = p.user_id 
left join likes l
on p.post_id = l.post_id
 left join comments c
 on p.post_id = c.post_id
 group by u.user_id,u.username
 order by engagement_rate desc ;
 
 -- Challenges 2
 -- Identify mutual followers.
 
select distinct
f1.user_id as user_1,
f1.follower_user_id as user_2
from followers f1
join followers f2
on f1.user_id = f2.follower_user_id
and f1.follower_user_id = f2.user_id
where f1.user_id < f2.user_id;

-- Challenges 3
-- Find most used hashtags by top 5 influencers.

select h.tag_name, count(distinct ph.post_id) as total_usage
from hashtags h join post_hashtags ph
on h.hashtag_id = ph.hashtag_id join posts p
on ph.post_id = p.post_id
where p.user_id in (
    select user_id
    from (
        select user_id from followers
        group by user_id
        order by count(distinct follower_user_id) desc, user_id
        limit 5
    ) as top5_influencers
)
group by h.hashtag_id, h.tag_name
order by total_usage desc;

-- Challenges 4
 -- Create a country-wise engagement leaderboard.
 
 select u.country,
 count(distinct l.like_id) total_likes,
 count(distinct c.comment_id) total_comment,
 count(distinct l.like_id) + count(distinct c.comment_id) total_engagement
 
 from users u join posts p
 on u.user_id = p.user_id 
 left join likes l
 on l.post_id = p.post_id  
 left join comments c
 on c.post_id = p.post_id
 group by u.country
 order by total_engagement desc;
