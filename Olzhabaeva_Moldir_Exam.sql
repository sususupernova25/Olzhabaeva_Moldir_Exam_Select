-- Task 1
SELECT 
f.title, 
f.length, 
f.rating
FROM film AS f
JOIN film_category AS fc ON f.film_id = fc.film_id
JOIN category AS c ON fc.category_id = c.category_id
WHERE c.name = 'Family'
ORDER BY f.title ASC;


-- Task 2
SELECT 
a.first_name, 
a.last_name
FROM actor AS a
JOIN film_actor AS fa ON a.actor_id = fa.actor_id
JOIN film AS f ON fa.film_id = f.film_id
WHERE f.title = 'Academy Dinosaur'
ORDER BY a.last_name ASC;


-- Task 3
SELECT 
    c.name AS category, 
    SUM(p.amount) AS total_revenue
FROM payment AS p
JOIN rental AS r ON p.rental_id = r.rental_id
JOIN inventory AS i ON r.inventory_id = i.inventory_id
JOIN film AS f ON i.film_id = f.film_id
JOIN film_category AS fc ON f.film_id = fc.film_id
JOIN category AS c ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY total_revenue DESC;


-- Task 4
SELECT 
    l.name AS language, 
    SUM(p.amount) AS total_revenue
FROM payment AS p
JOIN rental AS r ON p.rental_id = r.rental_id
JOIN inventory AS i ON r.inventory_id = i.inventory_id
JOIN film AS f ON i.film_id = f.film_id
JOIN language AS l ON f.language_id = l.language_id
GROUP BY l.name
ORDER BY total_revenue DESC;