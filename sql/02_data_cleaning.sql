-- Check for missing emails
SELECT customer_id, email
FROM customer
WHERE email IS NULL;

-- Identify duplicate payments
SELECT customer_id, rental_id, COUNT(*) as duplicate_count
FROM payment
GROUP BY customer_id, rental_id
HAVING COUNT(*) > 1;

-- Filter out cancelled rentals (example)
SELECT *
FROM rental
WHERE return_date IS NOT NULL;