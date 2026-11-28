-- Phase 1 baseline schema for the product catalog.
-- Text columns used by search (name, brand, subtitle, description) are intentionally unindexed.

CREATE TABLE products (
    id               UUID          PRIMARY KEY,
    sku              VARCHAR(32)   NOT NULL UNIQUE,
    slug             VARCHAR(255)  NOT NULL UNIQUE,
    name             VARCHAR(255)  NOT NULL,
    subtitle         VARCHAR(255),
    brand            VARCHAR(100)  NOT NULL,
    description      TEXT          NOT NULL,
    price            NUMERIC(10, 2) NOT NULL,
    compare_at_price NUMERIC(10, 2),
    currency         VARCHAR(3)    NOT NULL DEFAULT 'USD',
    stock_quantity   INTEGER       NOT NULL DEFAULT 0,
    status           VARCHAR(20)   NOT NULL DEFAULT 'ACTIVE',
    is_featured      BOOLEAN       NOT NULL DEFAULT FALSE,
    thumbnail_url    VARCHAR(512),
    attributes       JSONB         NOT NULL DEFAULT '{}'::jsonb,
    rating_avg       NUMERIC(2, 1),
    review_count     INTEGER       NOT NULL DEFAULT 0,
    created_at       TIMESTAMPTZ   NOT NULL,
    updated_at       TIMESTAMPTZ   NOT NULL,
    published_at     TIMESTAMPTZ,
    deleted_at       TIMESTAMPTZ
);
