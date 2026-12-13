CREATE TABLE IF NOT EXISTS category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE UNIQUE INDEX IF NOT EXISTS category_name_lower_key
    ON category (
        LOWER(TRIM(REGEXP_REPLACE(name, '[[:space:]]+', ' ', 'g')))
    );

CREATE INDEX IF NOT EXISTS idx_category_name
    ON category(name);