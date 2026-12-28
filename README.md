# Multi-Vendor E-Commerce Database

A PostgreSQL database for an online shop where many sellers list products and customers order from any of them. Built as a practice assignment: 25 tables, sample data and a few report queries.

## Main tables

```mermaid
erDiagram
    USERS ||--o| SELLER_PROFILES : "can be"
    USERS ||--o| CUSTOMER_PROFILES : "can be"
    USERS ||--o{ ADDRESSES : has
    SELLER_PROFILES ||--o{ PRODUCTS : sells
    PRODUCTS ||--o{ INVENTORY : "stocked as"
    WAREHOUSES ||--o{ INVENTORY : stores
    CUSTOMER_PROFILES ||--o{ ORDERS : places
    COUPONS |o--o{ ORDERS : "applied to"
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "ordered as"
    ORDERS ||--o{ PAYMENTS : "paid by"
    ORDER_ITEMS ||--o{ RETURNS : "returned as"
    RETURNS ||--o{ REFUNDS : "refunded by"
```

| Area | Tables |
| --- | --- |
| People | `users`, `customer_profiles`, `seller_profiles`, `addresses` |
| Catalogue | `categories`, `brands`, `products`, `product_categories`, `product_images` |
| Stock | `warehouses`, `inventory`, `stock_movements` |
| Buying | `carts`, `cart_items`, `orders`, `order_items`, `coupons`, `coupon_usage` |
| Money | `payments`, `payment_transactions`, `invoices`, `returns`, `refunds` |
| Feedback | `reviews`, `ratings` |

## Design choices

- One order can hold items from several sellers, so the seller is stored on each order item.
- The price is copied into `order_items`, so old orders stay correct when a product's price changes.
- PostgreSQL works out each item's `subtotal` itself, so it cannot disagree with quantity and price.
- Checks and foreign keys block bad data, such as negative stock or a coupon that does not exist.

## Run it

You need PostgreSQL 12 or newer. Run the files in this order:

```bash
git clone https://github.com/Sanskarrrrr30/multi-vendor-ecommerce-db-assignment.git
cd multi-vendor-ecommerce-db-assignment
createdb -U postgres shop
psql -U postgres -d shop -f ddl/01_create_tables.sql
psql -U postgres -d shop -f ddl/02_constraints_and_indexes.sql
psql -U postgres -d shop -f seed/01_users_seed.sql
psql -U postgres -d shop -f seed/02_catalog_seed.sql
psql -U postgres -d shop -f seed/03_inventory_seed.sql
psql -U postgres -d shop -f seed/04_orders_seed.sql
psql -U postgres -d shop -f queries/01_reports.sql
```

The last file prints sales per seller, products to restock, money kept after refunds, and a check that order totals add up.

## Limits

- All people, phone numbers and orders are made up. `password_hash` holds placeholder text, not real hashes.
- An order's total is stored, not calculated by the database. Query 4 finds any that do not match.
- There is no application on top, only the database.
