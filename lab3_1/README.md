# Lab 3.1 – ALTER TABLE, constraints, data (DB `telecom`)
Author: **Nahorniak Nazar**

`lab3_1_telecom_alter_and_data.sql` is standalone: it rebuilds the Lab 3 tables first, then:

1. `CREATE TABLE contract` creates a new table (like *invoice*): one contract, one consultant, one or more connections.
2. `ALTER TABLE contract ADD PRIMARY KEY`.
3. `connection` changes: drop the FKs to staff and subscriber, add `contract_id` and `activation_datetime`, drop `staff_id`, `subscriber_id`, `payment_type` and `connection_moment`.
4. `MODIFY` changes types: `phone_number` becomes `BIGINT(15)` (380XXXXXXXXX doesn't fit into INT) and `position` becomes `VARCHAR(20)`.
5. NULL / NOT NULL: `building_no` and `email` become optional.
6. New foreign keys: connection → contract, contract → staff / subscriber.
7. `UNIQUE` on user_name, phone_number, email, tariff_name and office_name. `DEFAULT` values: city `'Kyiv'`, status `'active'`, months `1`.
8. `INSERT` loads all tables.
9. `SELECT *` and `COUNT(*)` for every table.

Row counts: office 5 · staff 27 · subscriber 35 · tariff 14 · contract 140 · connection 244

A contract with `subscriber_id = NULL` is an anonymous prepaid starter pack (like an unregistered customer).

`telecom_erd_final_dbdesigner.txt` is the final 6-table model for erd.dbdesigner.net.

## How to run
1. Open MySQL Workbench and connect to the server.
2. Copy the script (on GitHub: **Raw** → select all, or the *Copy raw file* button) and paste it into a new Query tab.
3. Press **Ctrl+Shift+Enter** (run all). Results appear in the *Result* tabs at the bottom.

> No permission to `CREATE DATABASE` on the server? Comment out the `CREATE DATABASE` and `USE` lines and double-click your own schema in the *SCHEMAS* panel.
