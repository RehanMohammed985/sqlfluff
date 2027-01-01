-- MERGE with a joined table as the source

MERGE INTO stock AS t
USING deliveries AS d INNER JOIN items AS i ON d.item_id = i.id
ON t.item_id = d.item_id
WHEN MATCHED THEN
    UPDATE SET quantity = t.quantity + d.quantity
WHEN NOT MATCHED THEN
    INSERT (item_id, quantity) VALUES (i.id, d.quantity);

-- More than one join
MERGE INTO stock
USING deliveries
    LEFT JOIN items USING (item_id)
    NATURAL JOIN suppliers
    CROSS JOIN warehouses AS w
ON stock.item_id = deliveries.item_id AND stock.warehouse_id = w.id
WHEN MATCHED THEN
    DELETE;

-- The join can be in brackets
MERGE INTO stock AS t
USING (deliveries AS d FULL OUTER JOIN items AS i ON d.item_id = i.id)
ON t.item_id = i.id
WHEN MATCHED AND d.quantity IS NULL THEN
    DO NOTHING
WHEN NOT MATCHED BY SOURCE THEN
    DELETE
RETURNING merge_action(), t.item_id, d.quantity;

-- A bracketed join can itself be joined
MERGE INTO stock AS t
USING (deliveries AS d JOIN items AS i ON d.item_id = i.id)
    JOIN suppliers AS s ON d.supplier_id = s.id
ON t.item_id = i.id
WHEN MATCHED THEN
    UPDATE SET supplier_name = s.name;

-- The first item in the join can be a subquery or a function
MERGE INTO stock AS t
USING (SELECT item_id, sum(quantity) AS total FROM deliveries GROUP BY item_id) AS d
    JOIN items AS i ON d.item_id = i.id
ON t.item_id = d.item_id
WHEN MATCHED THEN
    UPDATE SET quantity = d.total;

MERGE INTO stock AS t
USING recent_deliveries(7) AS d
    JOIN items AS i ON d.item_id = i.id
ON t.item_id = d.item_id
WHEN MATCHED THEN
    UPDATE SET quantity = d.quantity;
