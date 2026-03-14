SELECT
    c.customer_id,
    COUNT(r.rental_id) AS total_rentals,
    SUM(p.amount) AS total_spent,
    AVG(p.amount) AS avg_payment
FROM customer c
JOIN rental r
    ON c.customer_id = r.customer_id
JOIN payment p
    ON r.rental_id = p.rental_id
GROUP BY c.customer_id;