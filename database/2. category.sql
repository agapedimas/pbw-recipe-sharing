CREATE TABLE IF NOT EXISTS category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT
);

-- Unique case-insensitive
ALTER TABLE category
DROP CONSTRAINT IF EXISTS category_name_key;

CREATE UNIQUE INDEX IF NOT EXISTS category_name_lower_key
    ON category (LOWER(name));

CREATE INDEX IF NOT EXISTS idx_category_name
    ON category(name);