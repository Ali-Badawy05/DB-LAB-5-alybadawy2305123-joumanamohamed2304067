# Lab 5: Complex Queries in SQL (Problem 2: Library)

This is the continuation of the Lab 4 library website. It keeps the Lab 4 pages and database structure, adds the `review` table, adds the Lab 5 Part II pages F2.1-F2.6, and includes the bonus `book_details` view.

## 1. Students
| Name | ID |
|------|----|
| Aly Badawy | 2304123 |
| Joumana Mohamed | 2304067 |

## 2. Technology
- Back end: Python 3 + Flask, PyMySQL
- Front end: HTML (Jinja templates), CSS, JavaScript
- Database: MySQL 8

## 3. Main files
```text
problem2_DDL.sql      creates the library database and the 7 required tables + users + bonus view
problem2_DML.sql      seed data, including 9 reviews
problem2_Queries.sql  SQL for F2.1 to F2.6
website/               Lab 4 website continued with Lab 5 pages
```

## 4. Run it on Windows
1. Install Python 3.10+ and MySQL 8.
2. Open Command Prompt in this folder.
3. Build the library database:
   ```text
   mysql -u root -p < problem2_DDL.sql
   mysql -u root -p < problem2_DML.sql
   ```
4. Build the registration database used by the login pages:
   ```text
   mysql -u root -p < website\database\registration_schema.sql
   ```
5. Open the website folder:
   ```text
   cd website
   ```
6. Create and activate the virtual environment if needed:
   ```text
   python -m venv venv
   venv\Scripts\activate
   pip install -r requirements.txt
   ```
7. Copy `.env.example` to `.env` and enter your MySQL password and secret key.
8. Start the website:
   ```text
   python app.py
   ```
9. Open `http://127.0.0.1:5000`, register/login, then open Library.

## 5. Lab 5 pages
| Req. | Page | Main SQL idea |
|------|------|---------------|
| F2.1 | `/search` | Scalar subquery + bonus view |
| F2.2 | `/catalogue` | NOT EXISTS + NOT EXISTS |
| F2.3 | `/reports` | Correlated subquery + bonus view |
| F2.4 | `/loans` | Derived table + EXISTS |
| F2.5 | `/most-borrowed` | LEFT JOIN + CASE + COALESCE + HAVING |
| F2.6 | `/authors-books` | UNION + INTERSECT + EXCEPT + UNION ALL |

## 6. Bonus
`book_details` is created in `problem2_DDL.sql` and is used by F2.1 and F2.3 instead of repeating the four catalogue joins.

## 7. Notes
- The `review` table has a primary key, two foreign keys, `CHECK (rating BETWEEN 1 AND 5)`, and `UNIQUE (book_id, member_id)` as required.
- The seed data contains more than 8 reviews and includes books with no review and books with multiple reviews having different ratings.
- MySQL 8.0.31+ is recommended because F2.6 uses `INTERSECT` and `EXCEPT`.
