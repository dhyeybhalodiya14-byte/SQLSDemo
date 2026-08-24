USE CSE_3B_422;

---------- PART-A ----------

-- 1. List all books with their authors.
SELECT b.TITLE, a.AUTHORNAME
FROM BOOK b
JOIN AUTHOR a ON b.AUTHORID = a.AUTHORID;

-- 2. List all books with their publishers.
SELECT b.TITLE, p.PUBLISHERNAME
FROM BOOK b
JOIN PUBLISHER p ON b.PUBLISHERID = p.PUBLISHERID;

-- 3. List all books with their authors and publishers.
SELECT b.TITLE, a.AUTHORNAME, p.PUBLISHERNAME
FROM BOOK b
JOIN AUTHOR a ON b.AUTHORID = a.AUTHORID
JOIN PUBLISHER p ON b.PUBLISHERID = p.PUBLISHERID;

-- 4. List all books published after 2010 with their authors and publisher and price.
SELECT b.TITLE, a.AUTHORNAME, p.PUBLISHERNAME, b.PRICE
FROM BOOK b
JOIN AUTHOR a ON b.AUTHORID = a.AUTHORID
JOIN PUBLISHER p ON b.PUBLISHERID = p.PUBLISHERID
WHERE b.PUBLICATIONYEAR > 2010;

-- 5. List all authors and the number of books they have written.
SELECT a.AUTHORNAME, COUNT(b.BOOKID) AS total_books
FROM AUTHOR a
LEFT JOIN BOOK b ON a.AUTHORID = b.AUTHORID
GROUP BY a.AUTHORID, a.AUTHORNAME;

-- 6. List all publishers and the total price of books they have published.
SELECT p.PUBLISHERNAME, SUM(b.PRICE) AS total_price
FROM PUBLISHER p
JOIN BOOK b ON p.PUBLISHERID = b.PUBLISHERID
GROUP BY p.PUBLISHERID, p.PUBLISHERNAME;

-- 7. List authors who have not written any books.
SELECT a.AUTHORNAME
FROM AUTHOR a
LEFT JOIN BOOK b ON a.AUTHORID = b.AUTHORID
WHERE b.BOOKID IS NULL;

-- 8. Display the total number of books written by each author along with the average price of their books.
SELECT a.AUTHORNAME, 
       COUNT(b.BOOKID) AS total_books, 
       AVG(b.PRICE) AS average_price
FROM AUTHOR a
JOIN BOOK b ON a.AUTHORID = b.AUTHORID
GROUP BY a.AUTHORID, a.AUTHORNAME;

-- 9. List each publisher along with the total number of books they have published, sorted from highest to lowest.
SELECT p.PUBLISHERNAME, COUNT(b.BOOKID) AS total_books
FROM PUBLISHER p
LEFT JOIN BOOK b ON p.PUBLISHERID = b.PUBLISHERID
GROUP BY p.PUBLISHERID, p.PUBLISHERNAME
ORDER BY total_books DESC;

-- 10. Display number of books published each year.
SELECT PUBLICATIONYEAR, COUNT(BOOKID) AS total_books
FROM BOOK
GROUP BY PUBLICATIONYEAR
ORDER BY PUBLICATIONYEAR ASC;