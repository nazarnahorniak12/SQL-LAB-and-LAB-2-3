# Lab 5 – joins (DB `telecom`)
Author: **Nahorniak Nazar**

The script is **standalone**:
- *PART 0* creates the database, the final tables (after Lab 3.1) and the data;
- *PART 1* contains the lab tasks;
- *PART 2* contains the homework.

You don't need to run the previous labs first.

| Task | What is used |
|---|---|
| 5.1 | table aliases (managers) |
| 5.2 | self join: employee ↔ manager |
| 5.3 | equijoin with `office` |
| 5.4 / 5.5 | INNER JOIN / NATURAL JOIN with `contract` |
| 5.6 | JOIN of 3 tables (+ subscriber) |
| 5.7 | LEFT JOIN … IS NULL (anonymous contracts) |
| 5.8 | organisational structure |
| 5.9 | UNION (can / cannot consult) |
| HW 1–3 | connections list (2 ways), office *Lviv Rynok* for a period, LEFT JOIN UNION RIGHT JOIN |

## How to run
1. Open MySQL Workbench and connect to the server.
2. Copy the script (on GitHub: **Raw** → select all, or the *Copy raw file* button) and paste it into a new Query tab.
3. Press **Ctrl+Shift+Enter** (run all). Results appear in the *Result* tabs at the bottom.

> No permission to `CREATE DATABASE` on the server? Comment out the `CREATE DATABASE` and `USE` lines and double-click your own schema in the *SCHEMAS* panel.

> Part 0 drops and recreates the tables `office, staff, subscriber, tariff, contract, connection`.
