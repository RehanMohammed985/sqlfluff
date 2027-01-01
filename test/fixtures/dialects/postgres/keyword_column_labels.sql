-- Any keyword can be a column label after an explicit AS, even a reserved one.
SELECT sort_order AS desc FROM menu_items;

SELECT
    is_active AS true,
    NOT is_active AS false,
    count(*) AS all,
    p.parent_id IS NULL AS Null,
    p.label AS check,
    p.label AS plain_label,
    p.label AS "order",
    p.label unmarked
FROM pages AS p
GROUP BY 1, 2;

SELECT q.label
FROM (SELECT ends_at AS end, label FROM events) AS q;

INSERT INTO menu_items (title) VALUES ('Soup') RETURNING id, sort_order AS desc;

UPDATE menu_items SET sort_order = 2 RETURNING sort_order AS desc, title AS column;

DELETE FROM menu_items WHERE id = 7 RETURNING sort_order AS desc, title;

MERGE INTO menu_items AS m
USING new_items AS n ON m.id = n.id
WHEN MATCHED THEN UPDATE SET title = n.title
RETURNING m.title AS default, m.sort_order AS desc;
