-- Total revenue
SELECT SUM(amount) AS total_revenue
FROM payment;

-- Average revenue per customer
SELECT AVG(total_spent) AS avg_revenue_per_customer
FROM (
    SELECT customer_id, SUM(amount) AS total_spent
    FROM payment
    GROUP BY customer_id
) AS customer_revenue;

-- Top 5 performing categories
SELECT c.name AS category, SUM(p.amount) AS revenue
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.name
ORDER BY revenue DESC
LIMIT 5;