-- ======================================
-- LeetCode Problem: friend requests ii who has the most friends
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/
-- Synced by: LinkCode
-- Date: 12/29/2026, 9:02:36 PM
-- ======================================


# Write your MySQL query statement below
with merge_col as(
select requester_id as id from RequestAccepted
Union All
select accepter_id as id from RequestAccepted)

select id,count(*) as num from merge_col 
group by id 
order by num DESC 
limit 1;