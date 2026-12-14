use Social_Media;

-- find top 10 active users combining posts and comments.
select u.user_id,u.username,
count(distinct p.post_id) as total_posts,
count(distinct c.comment_id)as total_comments,
count(distinct p.post_id) + count(distinct c.comment_id) as total_activity

from users u left join posts p
on p.user_id = u.user_id left join
comments c 
on u.user_id = c.user_id
group by u.user_id,u.username
order by total_activity desc
limit 10  ;

-- Find top 10 posts with most likes and username.
select p.post_id,u.username,
count(distinct l.like_id) as total_likes
from posts p left join users u
on p.user_id = u.user_id left join likes l
on p.post_id = l.post_id
group by p.post_id,u.username
order by total_likes desc
limit 10;

-- Find top 5 countries by average engagement (likes per post).

select u.country,
round(count(l.like_id) / nullif(count(distinct p.post_id), 0), 2) as avg_likes_per_post
from users u join posts p
on u.user_id = p.user_id left join likes l
on p.post_id = l.post_id
group by u.country
order by avg_likes_per_post desc
limit 5;

-- Discover trending hashtags (used in >20 posts) ,Find hashtags used in more than 20 posts.

select h.tag_name ,
count(distinct ph.post_id) post_count
from hashtags h join post_hashtags ph
on h.hashtag_id = ph.hashtag_id join
posts p on p.post_id =ph.post_id
group by h.tag_name
having count(distinct ph.post_id) > 20
order by post_count desc;

-- Identify top influencers (users with most followers).,Find users with maximum followers.
-- count followers for each user

select u.username,
count(distinct f1.follower_user_id )as follower_count
from users u join followers f1 
on f1.user_id = u.user_id
group by u.user_id, u.username
order by follower_count desc
limit 10;

-- Find users who follow others but never like or comment.

select user_id,username
from users u
where exists (
           select 1
           from followers f
           where u.user_id = f.follower_user_id
           )
           and not exists (
                 select 1 
                 from likes l
                 where l.user_id = u.user_id
                 )
		and not exists(
                     select 1
                     from comments c
                     where c.user_id = u.user_id);
                     
-- Find hashtags with the highest engagement (likes + comments).

select h.tag_name,
count(distinct l.like_id)+count(distinct c.comment_id) as total_engagement
from hashtags h 
join post_hashtags ph
on h.hashtag_id = ph.hashtag_id 
join posts p
on ph.post_id = p.post_id 
left join likes l
on p.post_id = l.post_id 
left join comments c 
on p.post_id = c.post_id
group by h.hashtag_id,h.tag_name
order by total_engagement desc;

-- Find the busiest hours or days for posting activity.
-- busiest hours for posting activity
select 
hour(created_at) as posting_hours,
count(post_id) as total_posts
from posts
group by hour(created_at)
order by total_posts desc;

--  busiest days for posting activity
-- to extract day of week use DAYNAME()

select 
dayname(created_at) posting_days,
count(post_id) as total_posts
from posts
group by dayname(created_at)
order by total_posts desc;

-- Identify inactive users (no posts, likes, or comments).

select u.user_id,u.username as inactive_user
from users u left join posts p 
on u.user_id = p.user_id left join likes l 
on u.user_id = l.user_id left join comments c
on u.user_id = c.user_id 
where p.post_id is null
and l.like_id is null
and c.comment_id is null;

-- find countries with most followed users.
select u.country,
count(distinct f.user_id) total_followed_users
from users u join followers f
on u.user_id = f.user_id
group by u.country
order by total_followed_users desc
limit 5;
