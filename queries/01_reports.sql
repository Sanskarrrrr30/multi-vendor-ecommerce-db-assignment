-- 1. Sales per seller (delivered and shipped orders, before coupons and refunds)
SELECT s.business_name,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.subtotal) AS sales
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN seller_profiles s ON s.seller_id = oi.seller_id
WHERE o.order_status IN ('delivered', 'shipped')
GROUP BY s.business_name
ORDER BY sales DESC;

-- 2. Products that need restocking
SELECT p.product_name, w.warehouse_name, i.quantity_available, i.reorder_threshold
FROM inventory i
JOIN products p ON p.product_id = i.product_id
JOIN warehouses w ON w.warehouse_id = i.warehouse_id
WHERE i.quantity_available < i.reorder_threshold
ORDER BY p.product_name;

-- 3. Money kept from each paid order after refunds
SELECT o.order_id, u.full_name, p.amount AS paid,
       COALESCE(SUM(r.refund_amount), 0) AS refunded,
       p.amount - COALESCE(SUM(r.refund_amount), 0) AS kept
FROM orders o
JOIN users u ON u.user_id = o.customer_id
JOIN payments p ON p.order_id = o.order_id AND p.payment_status = 'success'
LEFT JOIN refunds r ON r.payment_id = p.payment_id
GROUP BY o.order_id, u.full_name, p.payment_id
ORDER BY o.order_id;

-- 4. Check: orders whose total does not match their items and flat coupon (should return no rows)
SELECT o.order_id, o.total_amount, SUM(oi.subtotal) - COALESCE(c.discount_value, 0) AS expected
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
LEFT JOIN coupons c ON c.coupon_id = o.coupon_id AND c.discount_type = 'flat'
GROUP BY o.order_id, c.discount_value
HAVING o.total_amount <> SUM(oi.subtotal) - COALESCE(c.discount_value, 0);
