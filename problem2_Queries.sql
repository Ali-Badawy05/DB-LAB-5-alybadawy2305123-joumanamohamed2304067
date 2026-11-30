-- Problem 2: Lab 5 queries for website pages
USE library;

-- F2.1
-- Books that cost more than the average price of the library.
SELECT bd.title, bd.price,
       (SELECT AVG(price) FROM book_details) AS average_price
FROM book_details bd
WHERE bd.price > (SELECT AVG(price) FROM book_details)
ORDER BY bd.price DESC;

-- F2.2 (a)
-- Books that were never borrowed using NOT EXISTS.
SELECT b.book_id, b.title, b.price, b.publish_year
FROM book b
WHERE NOT EXISTS (
    SELECT *
    FROM loan l
    WHERE l.book_id = b.book_id
)
ORDER BY b.title;

-- F2.2 (b)
-- Members who never borrowed a book using NOT EXISTS.
SELECT m.member_id, m.name, m.email
FROM member m
WHERE NOT EXISTS (
    SELECT *
    FROM loan l
    WHERE l.member_id = m.member_id
)
ORDER BY m.name;

-- F2.3 (a)
-- Most expensive book in each category using a correlated subquery.
SELECT bd.category, bd.title, bd.price
FROM book_details bd
WHERE bd.price = (
    SELECT MAX(x.price)
    FROM book_details x
    WHERE x.category = bd.category
)
ORDER BY bd.category, bd.title;

-- F2.3 (b)
-- Books that cost more than the average price of their own category.
SELECT bd.category, bd.title, bd.price
FROM book_details bd
WHERE bd.price > (
    SELECT AVG(x.price)
    FROM book_details x
    WHERE x.category = bd.category
)
ORDER BY bd.category, bd.price DESC;

-- F2.4 (a)
-- Average number of loans per member, including members with 0 loans,
-- and the members whose number of loans is above that average.
SELECT m.member_id, m.name, COUNT(l.loan_id) AS loans,
       (SELECT AVG(t.loan_count)
        FROM (
            SELECT m2.member_id, COUNT(l2.loan_id) AS loan_count
            FROM member m2
            LEFT JOIN loan l2 ON l2.member_id = m2.member_id
            GROUP BY m2.member_id
        ) t) AS average_loans
FROM member m
LEFT JOIN loan l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(t.loan_count)
    FROM (
        SELECT m2.member_id, COUNT(l2.loan_id) AS loan_count
        FROM member m2
        LEFT JOIN loan l2 ON l2.member_id = m2.member_id
        GROUP BY m2.member_id
    ) t
)
ORDER BY loans DESC, m.name;

-- F2.4 (b)
-- Authors who have at least one book that was borrowed.
SELECT a.author_id, a.name AS author
FROM author a
WHERE EXISTS (
    SELECT *
    FROM book b
    JOIN loan l ON l.book_id = b.book_id
    WHERE b.author_id = a.author_id
)
ORDER BY a.name;

-- F2.5 (a)
-- Every book with number of reviews, average rating and a label.
SELECT b.book_id,
       b.title,
       COUNT(r.review_id) AS reviews,
       COALESCE(ROUND(AVG(r.rating), 2), 0) AS average_rating,
       CASE
           WHEN COUNT(r.review_id) = 0 THEN 'No review'
           WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
           WHEN AVG(r.rating) >= 3.5 THEN 'Good'
           ELSE 'Fair'
       END AS rating_level
FROM book b
LEFT JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY b.book_id;

-- F2.5 (b)
-- Books whose average rating is higher than the average of all ratings.
SELECT b.book_id, b.title, ROUND(AVG(r.rating), 2) AS average_rating
FROM book b
JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(r2.rating) FROM review r2)
ORDER BY average_rating DESC, b.title;

-- F2.6 (a)
-- Countries of authors and publishers, each country once.
SELECT country FROM author
UNION
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (b)
-- Countries that have both an author and a publisher.
SELECT country FROM author
INTERSECT
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (c)
-- Countries that have an author but no publisher.
SELECT country FROM author
EXCEPT
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (d)
-- One list of authors and members with their type.
SELECT name, 'Author' AS type
FROM author
UNION ALL
SELECT name, 'Member' AS type
FROM member
ORDER BY name;
