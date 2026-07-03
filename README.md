# SQL Playground

A hands-on PostgreSQL learning notebook covering advanced SQL concepts
through a realistic e-commerce schema. Each file is a runnable, commented
set of queries organized by topic.

## Stack

- PostgreSQL 16 (hosted on Neon)
- pgAdmin 4

## Schema

Six-table e-commerce model: users, categories, products, orders,
order_items, reviews. See `01-schema/schema-diagram.png`.

## Topics Covered

- **Schema design & normalization** (1NF/2NF/3NF, keys, constraints)
- **Joins & subqueries** — INNER/LEFT/RIGHT/FULL, correlated subqueries
- **CTEs & window functions** — ROW_NUMBER, RANK, DENSE_RANK, PARTITION BY, nested aggregates
- **Performance** — B-tree indexes, composite indexes, EXPLAIN ANALYZE, query plan reading
- **Transactions** — ACID, isolation levels, SELECT FOR UPDATE, deadlock handling
- **Advanced PostgreSQL** — [whatever Day 5 covered]

## Structure

`01-schema/` — table creation and seed data
`02-queries/` — joins, subqueries, CTEs, window functions
`03-performance/` — indexes, EXPLAIN ANALYZE, transactions
`04-advanced/` — advanced PostgreSQL features

## How to run

1. Connect pgAdmin to a PostgreSQL 16 instance (local or cloud)
2. Create a database, e.g. `ecommerce`
3. Run `01-schema/01-create-tables.sql` then `02-seed-data.sql`
4. Explore the numbered files in `02-queries/` onward
