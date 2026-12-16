# Lab 7 – subqueries (DB `telecom`)
Author: **Nahorniak Nazar**

The script is **standalone**:
- *PART 0* creates the database, the final tables (after Lab 3.1) and the data;
- *PART 1* contains the lab tasks;
- *PART 2* contains the homework.

You don't need to run the previous labs first.

| Task | What is used |
|---|---|
| 7.1 | subquery in WHERE (rate > average) |
| 7.2 | `IN (SELECT …)` – Kyiv offices |
| 7.3 | subquery in HAVING |
| 7.4 | NOT IN / NOT EXISTS – staff without contracts |
| 7.5 | correlated subquery – best seller in every office |
| 7.6 | HAVING with a subquery |
| HW 1–3 | the Lab 6 homework rewritten with subqueries / derived tables |

## How to run
1. Open MySQL Workbench and connect to the server.
2. Copy the script (on GitHub: **Raw** → select all, or the *Copy raw file* button) and paste it into a new Query tab.
3. Press **Ctrl+Shift+Enter** (run all). Results appear in the *Result* tabs at the bottom.

> No permission to `CREATE DATABASE` on the server? Comment out the `CREATE DATABASE` and `USE` lines and double-click your own schema in the *SCHEMAS* panel.

> Part 0 drops and recreates the tables `office, staff, subscriber, tariff, contract, connection`.
