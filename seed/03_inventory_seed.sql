-- WAREHOUSES

INSERT INTO warehouses (warehouse_name, city, state, capacity)
VALUES
('North Hub', 'Delhi', 'Delhi', 5000),
('South Hub', 'Bangalore', 'Karnataka', 4000);

-- INVENTORY (Dell Inspiron and Adidas Hoodie are below their reorder level)

INSERT INTO inventory (product_id, warehouse_id, quantity_available, reorder_threshold)
VALUES
(1, 1, 40, 10),
(1, 2, 25, 10),
(2, 1, 30, 10),
(3, 2, 4, 10),
(4, 2, 15, 5),
(5, 1, 60, 20),
(6, 1, 8, 15),
(7, 2, 35, 10),
(8, 1, 120, 25);

-- STOCK MOVEMENTS

INSERT INTO stock_movements (inventory_id, movement_type, quantity, notes)
VALUES
(1, 'stock_in', 41, 'Opening stock'),
(1, 'stock_out', 1, 'Order 1'),
(4, 'stock_in', 5, 'Opening stock'),
(4, 'stock_out', 1, 'Order 3');
