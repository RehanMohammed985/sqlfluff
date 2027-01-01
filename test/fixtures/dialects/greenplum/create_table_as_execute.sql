CREATE TABLE recent_orders AS EXECUTE recent;

CREATE TEMP TABLE recent_orders (order_id, total) AS
EXECUTE recent(30) WITH NO DATA
DISTRIBUTED BY (order_id);
