-- Foreign keys for tables that are created after the tables that use them

ALTER TABLE orders
    ADD CONSTRAINT orders_coupon_fk
    FOREIGN KEY (coupon_id) REFERENCES coupons(coupon_id);

ALTER TABLE customer_profiles
    ADD CONSTRAINT customer_preferred_address_fk
    FOREIGN KEY (preferred_address_id) REFERENCES addresses(address_id)
    ON DELETE SET NULL;

-- A product appears once per cart (change the quantity instead),
-- and a review has one rating

ALTER TABLE cart_items ADD CONSTRAINT cart_items_unique UNIQUE (cart_id, product_id);
ALTER TABLE ratings ADD CONSTRAINT ratings_review_unique UNIQUE (review_id);

-- PostgreSQL does not index foreign keys by itself

CREATE INDEX idx_products_seller ON products(seller_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_order ON payments(order_id);
CREATE INDEX idx_reviews_product ON reviews(product_id);
