-- Run once on a fresh database. All member data is fictional.
USE librarydesk;
START TRANSACTION;
INSERT INTO books (id,title,author,genre,isbn,copies) VALUES
(1,'The Secret Garden','Frances Hodgson Burnett','Fiction','DEMO-001',3),
(2,'Introduction to Algorithms','Thomas H. Cormen et al.','Computing','DEMO-002',2),
(3,'A Brief History of Time','Stephen Hawking','Science','DEMO-003',2),
(4,'The Blue Umbrella','Ruskin Bond','Fiction','DEMO-004',4),
(5,'Database System Concepts','Silberschatz et al.','Computing','DEMO-005',1),
(6,'Wings of Fire','A. P. J. Abdul Kalam and Arun Tiwari','Biography','DEMO-006',3);
INSERT INTO members (id,name,email) VALUES
(1,'Ira Sen','ira@example.com'),(2,'Kabir Roy','kabir@example.com'),
(3,'Maya Das','maya@example.com'),(4,'Arun Dey','arun@example.com');
INSERT INTO loans(book_id,member_id,issued_on,due_on,returned_on) VALUES
(1,1,CURRENT_DATE-INTERVAL 4 DAY,CURRENT_DATE+INTERVAL 10 DAY,NULL),
(2,2,CURRENT_DATE-INTERVAL 20 DAY,CURRENT_DATE-INTERVAL 6 DAY,NULL),
(5,3,CURRENT_DATE-INTERVAL 2 DAY,CURRENT_DATE+INTERVAL 12 DAY,NULL),
(4,4,CURRENT_DATE-INTERVAL 18 DAY,CURRENT_DATE-INTERVAL 4 DAY,CURRENT_DATE-INTERVAL 8 DAY);
COMMIT;
