SELECT
    cat.name AS category,
    COUNT(r.rental_id) AS rentals
FROM rental r
JOIN inventory i
    ON r.inventory_id = i.inventory_id
JOIN film f
    ON i.film_id = f.film_id
JOIN film_category fc
    ON f.film_id = fc.film_id
JOIN category cat
    ON fc.category_id = cat.category_id
GROUP BY cat.name
ORDER BY rentals DESC;