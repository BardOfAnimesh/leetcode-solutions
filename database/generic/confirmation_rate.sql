-- ======================================
-- LeetCode Problem: confirmation rate
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/confirmation-rate/
-- Synced by: LinkCode
-- Date: 12/31/2026, 11:21:22 PM
-- ======================================


# Write your MySQL query statement below

select s.user_id,ROUND(AVG(IF(c.action = 'confirmed', 1, 0)), 2) AS confirmation_rate
from Signups as s LEFT JOIN Confirmations AS c 
ON s.user_id = c.user_id
GROUP BY s.user_id
