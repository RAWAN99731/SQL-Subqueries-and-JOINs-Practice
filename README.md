# SQL Subqueries and JOINs Practice

A collection of SQL exercises I solved while learning subqueries and JOINs in SQL Server, using the **Bike** sample database.

## Database

The exercises use these tables from the `production` schema:

- `production.products`
- `production.brands`
- `production.categories`

## What's inside

The file `subqueries_practice.sql` has two parts:

**Part 1: Subqueries**
- Scalar subqueries (`AVG`, `MAX`)
- Subqueries with `IN` and `NOT IN`
- Correlated subqueries
- Combining `IN` with a correlated subquery

**Part 2: The same problems solved with JOINs**
- `INNER JOIN`
- `LEFT JOIN ... IS NULL` (anti-join)
- `JOIN` with a correlated subquery

Each query has its question written as a comment above it.

## Key takeaways

- `IN` checks existence only, so it never returns duplicates. `JOIN` returns one row per match, so `DISTINCT` may be needed.
- `JOIN` lets you display columns from both tables.
- `LEFT JOIN ... IS NULL` is a safer alternative to `NOT IN` when NULLs are possible.
- An empty result is not always an error. Verify with a test case.

## Tools

- SQL Server
- SQL Server Management Studio (SSMS)

## Author

Rawan
