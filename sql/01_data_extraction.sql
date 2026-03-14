-- Extract all customers
SELECT *
FROM customer;

-- Extract all payments
SELECT *
FROM payment;

-- Extract all rentals with customer and film info
SELECT r.rental_id, r.rental_date, c.customer_id, c.first_name, c.last_name,
       f.film_id, f.title, f.release_year
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN customer c ON r.customer_id = c.customer_id;