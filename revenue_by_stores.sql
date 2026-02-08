SELECT 
    s.store_id,
    SUM(p.amount) AS revenue
FROM payment p
JOIN staff st 
    ON p.staff_id = st.staff_id
JOIN store s 
    ON st.store_id = s.store_id
GROUP BY s.store_id
ORDER BY revenue DESC;
