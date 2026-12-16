# SQL labs 2–7 · database `telecom`

**Subject area:** information system for a telecom operator
**Author:** Nahorniak Nazar
**DBMS:** MySQL 5.7 / 8.x (MySQL Workbench)

| Folder | Topic | Script |
|---|---|---|
| `lab2` | ER model (+ `company/`) | `Nahorniak_lab2_telecom_ER.drawio` |
| `lab3` | physical model | `telecom.sql` + `telecom_erd_dbdesigner.txt` |
| `lab3_1` | ALTER TABLE, constraints, data | `lab3_1_telecom_alter_and_data.sql` |
| `lab4` | simple queries | `lab4_telecom_select.sql` |
| `lab5` | joins | `lab5_telecom_joins.sql` |
| `lab6` | functions, GROUP BY, HAVING | `lab6_telecom_functions.sql` |
| `lab7` | subqueries | `lab7_telecom_subqueries.sql` |

Every script is standalone. Copy it from GitHub, paste it into MySQL Workbench and run it with **Ctrl+Shift+Enter**. The script creates the database, the tables and the data by itself.

Final model: `office` 1–N `staff` (`manager_id` → staff) 1–N `contract` 1–N `connection` N–1 `tariff`; `contract` N–0..1 `subscriber`.
Mapping to *company*: office → department, staff → employee, subscriber → customer, tariff → product, contract → invoice, connection → orders.
