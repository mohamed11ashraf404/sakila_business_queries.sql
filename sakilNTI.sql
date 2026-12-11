use sakila


-- Part 1: SELECT & WHERE
-- ============================================================
-- 1
SELECT * FROM customer;
-- 2
SELECT first_name, last_name FROM customer;
-- 3
SELECT title, description FROM film;
-- 4
SELECT * FROM customer WHERE active = 1;
-- 5
SELECT * FROM customer WHERE active = 0;
-- 6
SELECT * FROM customer WHERE store_id = 1;
-- 7
SELECT * FROM customer WHERE store_id = 2;
-- 8
SELECT * FROM film WHERE rating = 'PG';
-- 9
SELECT * FROM film WHERE rating = 'R';
-- 10
SELECT * FROM film WHERE rating = 'G';
-- 11
SELECT * FROM film WHERE rental_rate = 0.99;
-- 12
SELECT * FROM film WHERE rental_rate = 4.99;
-- 13
SELECT * FROM film WHERE length > 150;
-- 14
SELECT * FROM film WHERE length < 60;
-- 15
SELECT * FROM film WHERE replacement_cost > 25;
-- 16
SELECT * FROM film WHERE replacement_cost < 15;
-- 17
SELECT * FROM payment WHERE amount = 5.99;
-- 18
SELECT * FROM payment WHERE amount > 7;
-- 19
SELECT * FROM customer WHERE first_name = 'JOHN';
-- 20
SELECT * FROM customer WHERE last_name = 'SMITH';
-- 21
SELECT * FROM staff WHERE store_id = 1;
-- 22
SELECT * FROM staff WHERE store_id = 2;
-- 23
SELECT * FROM rental WHERE rental_date > '2005-06-01';
-- 24
SELECT * FROM payment WHERE payment_date > '2005-07-01';
-- 25
SELECT * FROM film WHERE rental_duration = 5;
-- 26
SELECT * FROM film WHERE rental_duration > 5;
-- 27
SELECT * FROM customer WHERE address_id > 100;
-- 28
SELECT * FROM film WHERE language_id = 1;
-- 29
SELECT * FROM payment WHERE customer_id = 10;
-- 30
SELECT * FROM rental WHERE customer_id = 20;


-- Part 2: AND - OR - NOT - BETWEEN
-- ============================================================
-- 31
SELECT * FROM customer WHERE active = 1 AND store_id = 1;
-- 32
SELECT * FROM customer WHERE active = 1 AND store_id = 2;
-- 33
SELECT * FROM film WHERE rating = 'PG' AND rental_rate < 3;
-- 34
SELECT * FROM film WHERE rating = 'R' AND length > 120;
-- 35
SELECT * FROM film WHERE rental_rate > 2 AND replacement_cost > 20;
-- 36
SELECT * FROM customer WHERE store_id = 1 OR store_id = 2;
-- 37
SELECT * FROM film WHERE rating = 'G' OR rating = 'PG';
-- 38
SELECT * FROM film WHERE rating = 'PG-13' OR rating = 'R';
-- 39
SELECT * FROM payment WHERE amount BETWEEN 2 AND 6;
-- 40
SELECT * FROM film WHERE length BETWEEN 80 AND 120;
-- 41
SELECT * FROM film WHERE replacement_cost BETWEEN 15 AND 25;
-- 42
SELECT * FROM customer WHERE customer_id BETWEEN 10 AND 30;
-- 43
SELECT * FROM rental WHERE rental_id BETWEEN 100 AND 200;
-- 44
SELECT * FROM payment WHERE NOT amount = 5.99;
-- 45
SELECT * FROM film WHERE NOT rating = 'R';
-- 46
SELECT * FROM customer WHERE NOT active = 1;
-- 47
SELECT * FROM film WHERE NOT rental_rate = 0.99;
-- 48
SELECT * FROM payment WHERE amount > 3 AND amount < 8;
-- 49
SELECT * FROM film WHERE rating = 'PG' AND length BETWEEN 90 AND 150;
-- 50
SELECT * FROM customer WHERE active = 1 AND (store_id = 2 OR store_id = 1);


-- Part 3: DISTINCT
-- ============================================================
-- 51
SELECT DISTINCT rating FROM film;
-- 52
SELECT DISTINCT rental_rate FROM film;
-- 53
SELECT DISTINCT rental_duration FROM film;
-- 54
SELECT DISTINCT length FROM film;
-- 55
SELECT DISTINCT replacement_cost FROM film;
-- 56
SELECT DISTINCT store_id FROM customer;
-- 57
SELECT DISTINCT language_id FROM film;
-- 58
SELECT DISTINCT amount FROM payment;
-- 59
SELECT DISTINCT staff_id FROM payment;
-- 60
SELECT DISTINCT customer_id FROM rental;
-- 61
SELECT DISTINCT film_id FROM inventory;
-- 62
SELECT DISTINCT rental_date FROM rental;
-- 63
SELECT DISTINCT payment_date FROM payment;
-- 64
SELECT DISTINCT rating, rental_rate FROM film;
-- 65
SELECT DISTINCT rental_duration, replacement_cost FROM film;


-- Part 4: LIMIT
-- ============================================================
-- 66
SELECT * FROM customer LIMIT 5;
-- 67
SELECT * FROM film LIMIT 10;
-- 68
SELECT * FROM payment LIMIT 15;
-- 69
SELECT * FROM rental LIMIT 20;
-- 70
SELECT * FROM staff LIMIT 3;
-- 71
SELECT title, rating FROM film LIMIT 8;
-- 72
SELECT first_name, last_name, email FROM customer LIMIT 10;
-- 73
SELECT payment_id, amount FROM payment LIMIT 5;
-- 74
SELECT title, rental_rate FROM film LIMIT 7;
-- 75
SELECT * FROM inventory LIMIT 12;
-- 76  
SELECT * FROM customer LIMIT 10 OFFSET 9;
-- 77  
SELECT * FROM film LIMIT 5 OFFSET 19;
-- 78  
SELECT * FROM payment LIMIT 10 OFFSET 14;
-- 79
SELECT * FROM film ORDER BY length DESC LIMIT 3;
-- 80
SELECT * FROM customer ORDER BY first_name ASC LIMIT 5;


-- Part 5: ORDER BY
-- ============================================================
-- 81
SELECT * FROM customer ORDER BY first_name ASC;
-- 82
SELECT * FROM customer ORDER BY last_name DESC;
-- 83
SELECT * FROM film ORDER BY rental_rate ASC;
-- 84
SELECT * FROM film ORDER BY rental_rate DESC;
-- 85
SELECT * FROM film ORDER BY length ASC;
-- 86
SELECT * FROM film ORDER BY length DESC;
-- 87
SELECT * FROM film ORDER BY replacement_cost DESC;
-- 88
SELECT * FROM payment ORDER BY amount ASC;
-- 89
SELECT * FROM payment ORDER BY amount DESC;
-- 90
SELECT * FROM rental ORDER BY rental_date DESC;
-- 91
SELECT * FROM customer ORDER BY customer_id DESC;
-- 92
SELECT * FROM film ORDER BY title ASC;
-- 93
SELECT * FROM film ORDER BY rating ASC;
-- 94
SELECT * FROM payment ORDER BY payment_date DESC;
-- 95
SELECT * FROM staff ORDER BY first_name ASC;
-- 96
SELECT * FROM film ORDER BY rental_duration DESC;
-- 97
SELECT * FROM customer ORDER BY store_id, first_name;
-- 98
SELECT * FROM film ORDER BY rating, rental_rate;
-- 99
SELECT * FROM payment ORDER BY customer_id, amount DESC;
-- 100
SELECT * FROM film ORDER BY length ASC, rental_rate DESC;


-- Part 6: Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
-- ============================================================
-- 101
SELECT COUNT(*) AS total_customers FROM customer;
-- 102
SELECT COUNT(*) AS total_films FROM film;
-- 103
SELECT COUNT(*) AS total_payments FROM payment;
-- 104
SELECT COUNT(*) AS total_rentals FROM rental;
-- 105
SELECT COUNT(*) AS total_staff FROM staff;
-- 106
SELECT SUM(amount) AS total_payments FROM payment;
-- 107
SELECT AVG(amount) AS avg_payment FROM payment;
-- 108
SELECT MAX(amount) AS max_payment FROM payment;
-- 109
SELECT MIN(amount) AS min_payment FROM payment;
-- 110
SELECT AVG(length) AS avg_film_length FROM film;
-- 111
SELECT MAX(length) AS longest_film FROM film;
-- 112
SELECT MIN(length) AS shortest_film FROM film;
-- 113
SELECT MAX(replacement_cost) AS highest_replacement_cost FROM film;
-- 114
SELECT MIN(replacement_cost) AS lowest_replacement_cost FROM film;
-- 115
SELECT AVG(rental_rate) AS avg_rental_rate FROM film;
-- 116
SELECT SUM(replacement_cost) AS total_replacement_cost FROM film;
-- 117
SELECT MAX(rental_duration) AS max_rental_duration FROM film;
-- 118
SELECT MIN(rental_duration) AS min_rental_duration FROM film;
-- 119
SELECT COUNT(*) AS active_customers FROM customer WHERE active = 1;
-- 120
SELECT COUNT(*) AS inactive_customers FROM customer WHERE active = 0;
-- 121
SELECT AVG(replacement_cost) AS avg_replacement_cost FROM film;
-- 122
SELECT MAX(rental_rate) AS highest_rental_rate FROM film;
-- 123
SELECT MIN(rental_rate) AS lowest_rental_rate FROM film;
-- 124
SELECT COUNT(*) AS total_inventory FROM inventory;
-- 125
SELECT COUNT(DISTINCT customer_id) AS unique_paying_customers FROM payment;

-- Part 7: GROUP BY
-- ============================================================
-- 126
SELECT store_id, COUNT(*) AS num_customers
FROM customer
GROUP BY store_id;
-- 127
SELECT rating, COUNT(*) AS num_films
FROM film
GROUP BY rating;
-- 128
SELECT rating, AVG(rental_rate) AS avg_rental_rate
FROM film
GROUP BY rating;
-- 129
SELECT rating, MAX(length) AS max_length
FROM film
GROUP BY rating;
-- 130
SELECT rating, MIN(length) AS min_length
FROM film
GROUP BY rating;
-- 131
SELECT rating, AVG(length) AS avg_length
FROM film
GROUP BY rating;
-- 132
SELECT rental_duration, COUNT(*) AS num_films
FROM film
GROUP BY rental_duration;
-- 133
SELECT rental_rate, COUNT(*) AS num_films
FROM film
GROUP BY rental_rate;
-- 134
SELECT customer_id, SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id;
-- 135
SELECT customer_id, AVG(amount) AS avg_amount
FROM payment
GROUP BY customer_id;
-- 136
SELECT customer_id, COUNT(*) AS num_payments
FROM payment
GROUP BY customer_id;
-- 137
SELECT customer_id, MAX(amount) AS max_amount
FROM payment
GROUP BY customer_id;
-- 138
SELECT customer_id, MIN(amount) AS min_amount
FROM payment
GROUP BY customer_id;
-- 139
SELECT customer_id, COUNT(*) AS num_rentals
FROM rental
GROUP BY customer_id;
-- 140
SELECT staff_id, COUNT(*) AS num_payments
FROM payment
GROUP BY staff_id;
-- 141
SELECT staff_id, SUM(amount) AS total_amount
FROM payment
GROUP BY staff_id;
-- 142
SELECT staff_id, AVG(amount) AS avg_amount
FROM payment
GROUP BY staff_id;
-- 143
SELECT replacement_cost, COUNT(*) AS num_films
FROM film
GROUP BY replacement_cost;
-- 144
SELECT film_id, COUNT(*) AS num_inventory_records
FROM inventory
GROUP BY film_id;
-- 145
SELECT inventory_id, COUNT(*) AS num_rentals
FROM rental
GROUP BY inventory_id;
-- 146
SELECT staff_id, SUM(amount) AS total_payments
FROM payment
GROUP BY staff_id;
-- 147
SELECT active, COUNT(*) AS num_customers
FROM customer
GROUP BY active;
-- 148
SELECT language_id, COUNT(*) AS num_films
FROM film
GROUP BY language_id;
-- 149  (grouped by calendar day; use GROUP BY payment_date for the exact timestamp)
SELECT DATE(payment_date) AS payment_day, SUM(amount) AS total_amount
FROM payment
GROUP BY DATE(payment_date);
-- 150
SELECT DATE(payment_date) AS payment_day, COUNT(*) AS num_payments
FROM payment
GROUP BY DATE(payment_date);


-- Part 8: HAVING
-- ============================================================
-- 151
SELECT rating, COUNT(*) AS num_films
FROM film
GROUP BY rating
HAVING COUNT(*) > 100;
-- 152
SELECT rating, COUNT(*) AS num_films
FROM film
GROUP BY rating
HAVING COUNT(*) < 100;
-- 153
SELECT customer_id, COUNT(*) AS num_payments
FROM payment
GROUP BY customer_id
HAVING COUNT(*) > 20;
-- 154
SELECT customer_id, COUNT(*) AS num_payments
FROM payment
GROUP BY customer_id
HAVING COUNT(*) < 10;
-- 155
SELECT customer_id, SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 100;
-- 156
SELECT customer_id, AVG(amount) AS avg_amount
FROM payment
GROUP BY customer_id
HAVING AVG(amount) > 5;
-- 157
SELECT customer_id, MAX(amount) AS max_amount
FROM payment
GROUP BY customer_id
HAVING MAX(amount) > 8;
-- 158
SELECT rental_duration, COUNT(*) AS num_films
FROM film
GROUP BY rental_duration
HAVING COUNT(*) > 50;
-- 159
SELECT rental_rate, COUNT(*) AS num_films
FROM film
GROUP BY rental_rate
HAVING COUNT(*) > 100;
-- 160
SELECT rating, AVG(length) AS avg_length
FROM film
GROUP BY rating
HAVING AVG(length) > 100;
-- 161
SELECT staff_id, COUNT(*) AS num_payments
FROM payment
GROUP BY staff_id
HAVING COUNT(*) > 500;
-- 162
SELECT staff_id, SUM(amount) AS total_amount
FROM payment
GROUP BY staff_id
HAVING SUM(amount) > 3000;
-- 163
SELECT customer_id, COUNT(*) AS num_rentals
FROM rental
GROUP BY customer_id
HAVING COUNT(*) > 15;
-- 164
SELECT customer_id, SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id
HAVING SUM(amount) < 50;
-- 165
SELECT rating, MAX(replacement_cost) AS max_replacement_cost
FROM film
GROUP BY rating
HAVING MAX(replacement_cost) > 25;
-- 166
SELECT length, COUNT(*) AS num_films
FROM film
GROUP BY length
HAVING COUNT(*) > 10;
-- 167
SELECT amount, COUNT(*) AS times_occurred
FROM payment
GROUP BY amount
HAVING COUNT(*) > 100;
-- 168
SELECT customer_id, MIN(amount) AS min_amount
FROM payment
GROUP BY customer_id
HAVING MIN(amount) > 2;
-- 169
SELECT staff_id, AVG(amount) AS avg_amount
FROM payment
GROUP BY staff_id
HAVING AVG(amount) > 4;
-- 170
SELECT rating, AVG(rental_rate) AS avg_rental_rate
FROM film
GROUP BY rating
HAVING AVG(rental_rate) > 2;


-- Part 9: INNER JOIN - Two Tables Only
-- ============================================================
-- 171
SELECT c.first_name, c.last_name, p.amount
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id;
-- 172
SELECT c.first_name, c.last_name, p.payment_date
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id;
-- 173
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
WHERE p.amount > 5;
-- 174
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_amount
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;
-- 175
SELECT c.customer_id, c.first_name, c.last_name, COUNT(p.payment_id) AS num_payments
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;
-- 176
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_amount
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(p.amount) > 100;
-- 177
SELECT c.first_name, c.last_name, p.amount
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
ORDER BY p.amount DESC;
-- 178
SELECT c.customer_id, c.first_name, c.last_name, AVG(p.amount) AS avg_amount
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;
-- 179
SELECT f.title, l.name AS language_name
FROM film f
INNER JOIN language l ON f.language_id = l.language_id;
-- 180
SELECT f.title, l.name AS language_name
FROM film f
INNER JOIN language l ON f.language_id = l.language_id
WHERE l.name = 'English';
-- 181
SELECT f.title, l.language_id
FROM film f
INNER JOIN language l ON f.language_id = l.language_id;
-- 182
SELECT f.*, l.name AS language_name
FROM film f
INNER JOIN language l ON f.language_id = l.language_id;
-- 183
SELECT f.title, l.name AS language_name
FROM film f
INNER JOIN language l ON f.language_id = l.language_id
ORDER BY f.title ASC;
-- 184
SELECT f.title, i.inventory_id
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id;
-- 185
SELECT DISTINCT f.film_id, f.title
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
WHERE i.store_id = 1;
-- 186
SELECT DISTINCT f.film_id, f.title
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
WHERE i.store_id = 2;
-- 187
SELECT f.film_id, f.title, COUNT(i.inventory_id) AS num_inventory_records
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
GROUP BY f.film_id, f.title;
-- 188
SELECT f.title, i.store_id
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id;
-- 189
SELECT f.title, i.*
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
ORDER BY f.title;
-- 190
SELECT s.first_name, s.last_name, p.amount
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id;
-- 191
SELECT s.first_name, s.last_name, p.payment_date
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id;
-- 192
SELECT s.first_name, s.last_name, p.amount
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
WHERE p.amount > 5;
-- 193
SELECT s.staff_id, s.first_name, s.last_name, SUM(p.amount) AS total_processed
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name;
-- 194
SELECT s.staff_id, s.first_name, s.last_name, COUNT(p.payment_id) AS num_payments
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name;
-- 195
SELECT s.staff_id, s.first_name, s.last_name, SUM(p.amount) AS total_processed
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
HAVING SUM(p.amount) > 3000;
-- 196
SELECT c.name AS category_name, fc.film_id
FROM film_category fc
INNER JOIN category c ON fc.category_id = c.category_id;
-- 197
SELECT c.name AS category_name, c.category_id
FROM film_category fc
INNER JOIN category c ON fc.category_id = c.category_id;
-- 198
SELECT c.name AS category_name, fc.film_id
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
ORDER BY c.name, fc.film_id;
-- 199
SELECT DISTINCT c.name AS category_name
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
ORDER BY c.name ASC;
-- 200
SELECT c.name AS category_name, COUNT(fc.film_id) AS num_films
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name;

-- Part 10: Mixed Tasks - Challenge
-- ============================================================
-- 201
SELECT * FROM film ORDER BY rental_rate DESC LIMIT 5;
-- 202
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_payments
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_payments DESC
LIMIT 10;
-- 203
SELECT rating, COUNT(*) AS num_films
FROM film
GROUP BY rating
HAVING COUNT(*) > 50
ORDER BY num_films DESC;
-- 204
SELECT rating, AVG(rental_rate) AS avg_rental_rate
FROM film
GROUP BY rating
HAVING AVG(rental_rate) > 2;
-- 205
SELECT c.first_name, c.last_name, p.amount
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
WHERE p.amount > 5
ORDER BY p.amount DESC;
-- 206
SELECT customer_id, SUM(amount) AS total_payments
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 150;
-- 207
SELECT customer_id, COUNT(*) AS num_rentals
FROM rental
GROUP BY customer_id
HAVING COUNT(*) > 20;
-- 208
SELECT s.staff_id, s.first_name, s.last_name, SUM(p.amount) AS total_processed
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY total_processed DESC
LIMIT 5;
-- 209
SELECT rental_duration, COUNT(*) AS num_films
FROM film
GROUP BY rental_duration
ORDER BY num_films DESC;
-- 210
SELECT rating, AVG(length) AS avg_length
FROM film
GROUP BY rating
HAVING AVG(length) > 90;
-- 211
SELECT * FROM film ORDER BY replacement_cost DESC LIMIT 10;
-- 212
SELECT customer_id, COUNT(*) AS num_payments
FROM payment
GROUP BY customer_id
ORDER BY num_payments DESC;
-- 213
SELECT customer_id, AVG(amount) AS avg_amount
FROM payment
GROUP BY customer_id
HAVING AVG(amount) > 4
ORDER BY avg_amount DESC;
-- 214
SELECT film_id, title, replacement_cost
FROM film
ORDER BY replacement_cost DESC
LIMIT 10;
-- 215
SELECT rating, COUNT(*) AS num_films
FROM film
GROUP BY rating
HAVING COUNT(*) > 70;
-- 216
SELECT s.staff_id, s.first_name, s.last_name, SUM(p.amount) AS total_amount
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
HAVING COUNT(p.payment_id) > 100;
-- 217
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_payments
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_payments DESC
LIMIT 10;
-- 218
SELECT f.title, l.name AS language_name
FROM film f
INNER JOIN language l ON f.language_id = l.language_id
WHERE f.rental_rate > 2;
-- 219
SELECT f.title, i.inventory_id
FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
WHERE i.store_id = 1
ORDER BY f.title;
-- 220
SELECT c.name AS category_name, COUNT(fc.film_id) AS num_films
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
HAVING COUNT(fc.film_id) > 50;
-- 221
SELECT c.first_name, c.last_name, COUNT(p.payment_id) AS num_payments
FROM customer c
INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(p.payment_id) > 10;
-- 222
SELECT s.first_name, s.last_name, AVG(p.amount) AS avg_amount
FROM staff s
INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY avg_amount DESC;
-- 223
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS num_rentals
FROM customer c
INNER JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY num_rentals DESC
LIMIT 5;
-- 224
SELECT rating, rental_rate, COUNT(*) AS num_films
FROM film
GROUP BY rating, rental_rate;
-- 225
SELECT customer_id, staff_id, SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id, staff_id;