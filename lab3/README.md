# Lab 3 – physical data model (DB `telecom`)
Author: **Nahorniak Nazar** · subject area: information system for a telecom operator

`telecom.sql` creates the database and 5 tables (no data yet):

| table | analog in company | key columns |
|---|---|---|
| `office` | department | office_id |
| `staff` | employee | staff_id, office_id → office, manager_id → staff |
| `subscriber` | customer | subscriber_id |
| `tariff` | product | tariff_id |
| `connection` | orders | staff_id, tariff_id, subscriber_id |

Foreign keys are added at the end with `ALTER TABLE … ADD CONSTRAINT … FOREIGN KEY`, so the tables can be created in any order.

`telecom_erd_dbdesigner.txt` holds the same model as text for **https://erd.dbdesigner.net**. Create a new schema (MySQL), paste the text into the schema code editor, and the diagram is drawn automatically. The format follows the lab manual: `pk`, `increments`, `def()`, `null`, `*>`.

## How to run
1. Open MySQL Workbench and connect to the server.
2. Copy the script (on GitHub: **Raw** → select all, or the *Copy raw file* button) and paste it into a new Query tab.
3. Press **Ctrl+Shift+Enter** (run all). Results appear in the *Result* tabs at the bottom.

> No permission to `CREATE DATABASE` on the server? Comment out the `CREATE DATABASE` and `USE` lines and double-click your own schema in the *SCHEMAS* panel.
