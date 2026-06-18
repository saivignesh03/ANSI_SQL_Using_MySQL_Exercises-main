SELECT u.full_name,
COUNT(*) AS feedback_count
FROM Users u
JOIN Feedback f ON u.user_id=f.user_id
GROUP BY u.user_id,u.full_name
ORDER BY feedback_count DESC
LIMIT 5;