# Data Dictionary

Practice project by Simant Dhakal (December 2026). Synthetic orders data only — no real customer data.

## Table: orders
| Column | Type | Description |
|---|---|---|
| order_id | Integer / text ID | Unique identifier for the order; used for duplicate checks and order counts |
| order_date | Date | Date the order was placed, stored as a real date in yyyy-mm-dd format |
| city | Text | City where the order was placed |
| customer_segment | Text | Customer group, for example Consumer, Corporate or Home Office |
| product_id | Integer / text ID | Foreign key linking the order line to the products table |
| quantity | Integer | Number of units ordered; must be greater than 0 |
| unit_price | Decimal | Price per unit; revenue for a line is quantity * unit_price |

## Table: products
| Column | Type | Description |
|---|---|---|
| product_id | Integer / text ID | Unique identifier for the product |
| product_name | Text | Display name of the product |
| category | Text | Product category used for grouping revenue |

## Cleaning rules
- Trim leading and trailing spaces from text fields such as city and customer_segment (Excel TRIM / SQL TRIM).
- Use proper case for city names so "barrie", "BARRIE" and "Barrie" group together as "Barrie" (Excel PROPER).
- Store order_date as a real date, formatted yyyy-mm-dd — not as text — so month grouping and sorting work correctly.
- Check for duplicates by order_id: each order_id should appear once; investigate any order_id with a count greater than 1 before removing anything.
- Flag rows with missing values, quantity <= 0, or unit_price < 0 instead of silently including them in revenue totals.
- Keep the raw data unchanged and do cleaning on a copy, so every step can be re-checked.
