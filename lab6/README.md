# Lab 6 – functions, GROUP BY, HAVING (DB `telecom`)
Author: **Nahorniak Nazar**

The script is **standalone**:
- *PART 0* creates the database, the final tables (after Lab 3.1) and the data;
- *PART 1* contains the lab tasks;
- *PART 2* contains the homework.

You don't need to run the previous labs first.

| Task | What is used |
|---|---|
| 6.1 | LPAD, CONCAT_WS, LOWER (e-mail) |
| 6.2 | DATE_FORMAT, TIMESTAMPDIFF |
| 6.3 | COUNT, MIN, MAX, AVG, SUM |
| 6.4 | GROUP BY, COUNT(DISTINCT) |
| 6.5 | HAVING (one employee in Lviv; > 10 contracts) |
| HW 1 | tariffs as `[type] :: [name]` + upper-case category |
| HW 2 | revenue per month + `Quarter N - YYYY` |
| HW 3 | tariffs with revenue > 20000, TOP-10 subscribers |

## How to run
1. Open MySQL Workbench and connect to the server.
2. Copy the script (on GitHub: **Raw** → select all, or the *Copy raw file* button) and paste it into a new Query tab.
3. Press **Ctrl+Shift+Enter** (run all). Results appear in the *Result* tabs at the bottom.

> No permission to `CREATE DATABASE` on the server? Comment out the `CREATE DATABASE` and `USE` lines and double-click your own schema in the *SCHEMAS* panel.

> Part 0 drops and recreates the tables `office, staff, subscriber, tariff, contract, connection`.
