USE librarydesk;
-- 1. Catalog and search
SELECT * FROM books ORDER BY title;
SELECT * FROM books WHERE title LIKE '%database%';
-- 2. Availability calculated from active loans
SELECT b.id,b.title,b.copies, b.copies-COUNT(l.id) AS available
FROM books b LEFT JOIN loans l ON l.book_id=b.id AND l.returned_on IS NULL
GROUP BY b.id,b.title,b.copies;
-- 3. Loan history: three-table join
SELECT l.id,b.title,m.name,l.issued_on,l.due_on,l.returned_on
FROM loans l JOIN books b ON b.id=l.book_id JOIN members m ON m.id=l.member_id;
-- 4. Overdue books and days late
SELECT b.title,m.name,DATEDIFF(CURRENT_DATE,l.due_on) AS days_late
FROM loans l JOIN books b ON b.id=l.book_id JOIN members m ON m.id=l.member_id
WHERE l.returned_on IS NULL AND l.due_on<CURRENT_DATE;
-- 5. Genre totals
SELECT genre,COUNT(*) AS titles,SUM(copies) AS copies FROM books GROUP BY genre;
-- 6. Active borrowers (GROUP BY / HAVING)
SELECT m.id,m.name,COUNT(l.id) AS active_loans FROM members m JOIN loans l ON l.member_id=m.id
WHERE l.returned_on IS NULL GROUP BY m.id,m.name HAVING COUNT(l.id)>=1;
-- 7. Subquery: books never borrowed
SELECT title FROM books b WHERE NOT EXISTS (SELECT 1 FROM loans l WHERE l.book_id=b.id);
-- 8. Ranking with window function
SELECT b.title,COUNT(l.id) AS borrow_count,DENSE_RANK() OVER(ORDER BY COUNT(l.id) DESC) AS popularity_rank
FROM books b LEFT JOIN loans l ON b.id=l.book_id GROUP BY b.id,b.title;
-- 9. CRUD exercise; leaves no practice records (auto-increment may advance)
START TRANSACTION;
INSERT INTO books(title,author,genre,isbn,copies) VALUES('Practice title','Demo author','Demo','PRACTICE-001',1);
SET @practice=LAST_INSERT_ID();
UPDATE books SET copies=2 WHERE id=@practice;
SELECT * FROM books WHERE id=@practice;
DELETE FROM books WHERE id=@practice;
ROLLBACK;
