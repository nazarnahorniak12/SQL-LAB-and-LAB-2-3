# Lab 4 – simple queries (DB `telecom`)
Author: **Nahorniak Nazar**

The script is **standalone**:
- *PART 0* creates the database, the final tables (after Lab 3.1) and the data;
- *PART 1* contains the lab tasks;
- *PART 2* contains the homework.

You don't need to run the previous labs first.

| Task | What is used |
|---|---|
| 4.1–4.5 | SELECT, LIMIT, DISTINCT, ORDER BY (table `staff`) |
| 4.6–4.10 | WHERE, AND/OR, IN/LIKE/NOT, IS NULL, BETWEEN |
| 4.11–4.12 | CASE, column aliases |
| HW 1–7 | subscribers, tariff types, contract tariffs, women born 1990–2000, unlimited internet, prepaid 25/50 GB, anonymous contracts |

## How to run
1. Open MySQL Workbench and connect to the server.
2. Copy the script (on GitHub: **Raw** → select all, or the *Copy raw file* button) and paste it into a new Query tab.
3. Press **Ctrl+Shift+Enter** (run all). Results appear in the *Result* tabs at the bottom.

> No permission to `CREATE DATABASE` on the server? Comment out the `CREATE DATABASE` and `USE` lines and double-click your own schema in the *SCHEMAS* panel.

> Part 0 drops and recreates the tables `office, staff, subscriber, tariff, contract, connection`.
