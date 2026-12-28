-- COUPONS

INSERT INTO coupons (coupon_code, discount_type, discount_value, minimum_order_value, used_count, expires_at)
VALUES
('SAVE1000', 'flat', 1000, 50000, 1, '2030-12-31'),
('FEST10', 'percentage', 10, 2000, 0, '2030-12-31');

-- ORDERS (total_amount = item subtotals minus the coupon)

INSERT INTO orders
(customer_id, order_status, total_amount, shipping_address_id, billing_address_id, coupon_id, placed_at, delivered_at)
VALUES
(6, 'delivered', 74999, 1, 1, NULL, '2026-05-01 10:00', '2026-05-04 15:00'),
(7, 'delivered', 14997, 2, 2, NULL, '2026-05-03 12:30', '2026-05-07 11:00'),
(8, 'shipped', 64999, 3, 3, 1, '2026-05-10 09:15', NULL),
(9, 'pending', 2998, 4, 4, NULL, '2026-05-12 18:45', NULL),
(10, 'cancelled', 4999, 5, 5, NULL, '2026-05-13 20:10', NULL);

INSERT INTO order_items (order_id, product_id, seller_id, quantity, unit_price)
VALUES
(1, 1, 1, 1, 74999),
(2, 5, 3, 2, 5999),
(2, 6, 3, 1, 2999),
(3, 3, 2, 1, 65999),
(4, 8, 5, 2, 1499),
(5, 7, 4, 1, 4999);

INSERT INTO coupon_usage (coupon_id, customer_id, order_id) VALUES (1, 8, 3);

-- PAYMENTS

INSERT INTO payments (order_id, payment_method, payment_status, amount, paid_at)
VALUES
(1, 'UPI', 'success', 74999, '2026-05-01 10:02'),
(2, 'Card', 'success', 14997, '2026-05-03 12:33'),
(3, 'UPI', 'success', 64999, '2026-05-10 09:17'),
(4, 'UPI', 'pending', 2998, NULL),
(5, 'Card', 'refunded', 4999, '2026-05-13 20:12');

-- REVIEWS AND RATINGS

INSERT INTO reviews (product_id, customer_id, review_title, review_body, verified_purchase)
VALUES
(1, 6, 'Great phone', 'Fast, with a good camera.', TRUE),
(5, 7, 'Comfortable', 'Good for daily running.', TRUE);

INSERT INTO ratings (review_id, stars, moderation_status) VALUES (1, 5, 'approved'), (2, 4, 'approved');

-- RETURN AND REFUND (the hoodie from order 2)

INSERT INTO returns (order_item_id, return_reason, item_condition, return_status)
VALUES (3, 'Wrong size', 'unused', 'completed');

INSERT INTO refunds (return_id, payment_id, refund_amount, refund_method) VALUES (1, 2, 2999, 'Card');
