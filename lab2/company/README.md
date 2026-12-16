# ER-модель загальної БД «company» (завдання 1)

Виконав: Нагорняк Назар

Діаграму доповнено всіма атрибутами п'яти сутностей. Біля кожного кінця лінії стоїть кратність у нотації Чена (1 / N).

![company](Nahorniak_lab2_company_ER.png)

- **department**: department_id (PK), department_name, city, street, building_no (необов'язковий)
- **employee**: employee_id (PK), user_name, first_name, last_name, position, employment_date,
  department_id (FK, необов'язковий), manager_id (FK, необов'язковий), rate, bonus (необов'язковий)
- **customer**: customer_id (PK), first_name, last_name, gender, birth_date, phone_number, email, discount (необов'язковий)
- **product**: product_id (PK), product_name, product_description, category, manufacturer, product_type, amount, price
- **orders**: orders_id (PK), employee_id (FK), product_id (FK), customer_id (FK), transaction_type, transaction_moment, amount

Зв'язки: `works_for` (N:1), `manages` (1:N, рекурсивний), `places`, `sells`, `buys` (усі 1:N з боку orders).

Файли: `Nahorniak_lab2_company_ER.drawio` (сайт app.diagrams.net), `.png`, `_code.txt` (код для Extras → Edit Diagram).
