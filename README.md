# LibraryDesk — Library Circulation Management System

An independent, AI-assisted learning project for managing a small library's book collection, registered readers, book loans and returns. It is not an e-commerce application. Sample records are fictional; catalog codes beginning DEMO are placeholders, not real ISBNs.

## Features 
- Responsive overview of titles, copies, members, active loans and overdue loans.
- Book catalog and member CRUD, search and genre filtering.
- Issue a book for 1–60 days and record a return; keep historical loan records.
- Calculate availability from active loans; reject borrowing when no copies remain.
- Overdue status derived from the due date and return date.
- MySQL constraints, parameterized SQL and transaction with row locking for book issues and stock edits.
- Practice queries including JOIN, GROUP BY, HAVING, aggregates, a subquery, a window function and rollback.

## Stack and layout
HTML5, CSS3, vanilla JavaScript, Fetch API, Node.js, Express, MySQL 8.0.16+.

```
backend/    API, input validation, automated tests, configuration example
frontend/   HTML, CSS, JavaScript
database/   schema.sql, sample_data.sql, queries.sql
README.md  this guide
```

## Database design

| Table | Primary key | Other columns |
|---|---|---|
| books | id | title, author, genre, isbn, copies |
| members | id | name, email, joined_on |
| loans | id | book_id (FK), member_id (FK), issued_on, due_on, returned_on |

One book and one member can each have many loans. Available copies = total copies minus active (unreturned) loans. An unreturned loan is overdue only when its due date is earlier than the current database date. Returned loans remain in history. A book or member with loan history cannot be deleted.

## Windows setup in VS Code

1. Install Node.js 20+ and MySQL Server 8.0.16+ if not already installed. MySQL Workbench is optional but helpful.
2. Extract the ZIP, open the inner `librarydesk` folder in VS Code, and connect to the local MySQL instance in Workbench. From File > Open SQL Script, execute `database/schema.sql`. Execute `database/sample_data.sql` **once** on the fresh database. Then run `database/queries.sql` to examine the practice outputs. Do not repeatedly run the sample data script. If a failed repeat leaves a transaction open, execute `ROLLBACK;` and verify the records before doing anything else.
3. If you have administrator access, create a restricted account in a new Workbench query tab. Replace the example password with a strong local password; do not publish the resulting SQL containing your password. If the account already exists, reuse it or ask your administrator to configure its access. Do not reset or remove existing accounts unnecessarily.

```sql
CREATE USER 'library_app'@'127.0.0.1' IDENTIFIED BY 'ReplaceWithYourOwnPassword';
GRANT SELECT, INSERT, UPDATE, DELETE ON librarydesk.* TO 'library_app'@'127.0.0.1';
```

4. In a PowerShell terminal opened in the project root:

```powershell
cd backend
npm install
Copy-Item .env.example .env
```

5. Edit `backend/.env` with your actual local MySQL username, password and port. Keep DB_NAME=librarydesk and DB_HOST=127.0.0.1. Quote passwords containing `#` or spaces. Do not upload `.env`. The driver allows public-key retrieval only for the exact local loopback host to support local MySQL authentication. Do not reuse that setting for a remote or production database; use verified TLS.
6. In the same backend terminal:

```powershell
npm run check
npm test
npm start
```

7. Open http://localhost:3000 on the same computer. If port 3000 is occupied, change PORT=3001 in `.env`, restart and open http://localhost:3001. Express serves the frontend, so do not start Live Server.

## API endpoints

| Method | Path | Purpose |
|---|---|---|
| GET / POST | /api/books | List / add books |
| PUT / DELETE | /api/books/:id | Edit / delete unreferenced book |
| GET / POST | /api/members | List / add members |
| PUT / DELETE | /api/members/:id | Edit / delete unreferenced member |
| GET / POST | /api/loans | Loan history / issue book |
| POST | /api/loans/:id/return | Return book |
| GET | /api/dashboard | Overview and recent activity |

## Manual testing
On the fresh seed: 6 titles, 15 total copies, 4 members, 3 active loans, 1 overdue, 12 available copies (on the seed date).

- Add a fictional member and a book with one copy and a new catalog code. Edit and search the new records.
- Issue the book to that member for 14 days. Availability should fall to zero and active loans rise by one.
- The issue dialog should exclude the unavailable book. Verify its zero availability in Catalog.
- Return it and verify availability increases to one and the loan remains in history.
- Try returning the same loan twice: the UI no longer offers the action. The API rejects a second return.
- Try deleting the book/member with history: the operation should be rejected.
- Add a separate unused book or member, then delete it to exercise CRUD.
- Filter overdue loans; compare the results with `database/queries.sql` in Workbench.
- Refresh the browser and confirm data persists. Keep all test records fictional.

## Publish your own learning repository
Create an empty public GitHub repository named `librarydesk-management-system` in your own account, only if permitted. In the project root (not backend):

```powershell
git init
git check-ignore backend/.env
git add .
git status
```

Ensure `.env`, credentials, database dumps containing real data and `node_modules` are absent from staged files. Then:

```powershell
git commit -m "Add LibraryDesk circulation learning project"
git branch -M main
git remote add origin YOUR_ACTUAL_REPOSITORY_HTTPS_URL
git push -u origin main
```

Replace the URL placeholder with the actual HTTPS URL copied from your own newly created GitHub repository. If origin already exists, use `git remote set-url origin` instead. Check public access in a private browser window. No live deployment is necessary to share source code, subject to the application form's evidence requirements.

## Testing status and limitations
The source passed JavaScript syntax checks and six automated input validation tests in the generation environment. Full API, MySQL and browser integration have not been tested there; run the local checklist before claiming those features were personally tested. This is a local learning demo, without authentication, roles, fines, renewals, production security or live deployment. It binds to loopback only. AI assistance prepared the initial code. Understand, test and adapt the code yourself, and describe your actual contributions honestly in any application. Do not submit it if your recruitment rules prohibit AI-assisted work.
