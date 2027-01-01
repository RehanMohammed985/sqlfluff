CREATE TABLE recent_orders AS EXECUTE recent;

CREATE TABLE recent_orders AS EXECUTE recent(30);

CREATE TABLE recent_orders AS EXECUTE recent (30, 'shipped');

CREATE TABLE recent_orders AS EXECUTE recent WITH DATA;

CREATE TABLE recent_orders AS EXECUTE recent(30) WITH NO DATA;

CREATE TABLE IF NOT EXISTS recent_orders AS EXECUTE recent;

CREATE TEMP TABLE recent_orders ON COMMIT DROP AS EXECUTE recent;

CREATE UNLOGGED TABLE recent_orders (order_id, total) AS
EXECUTE "Recent Orders" WITH NO DATA;

EXPLAIN ANALYZE CREATE TABLE recent_orders AS EXECUTE recent;
