CREATE TABLE IF NOT EXISTS recipe_ingredient (
    recipe_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    quantity NUMERIC(10, 2),
    unit VARCHAR(50),
    notes VARCHAR(255),

    PRIMARY KEY (recipe_id, name),

    CONSTRAINT fk_recipe_ingredient_recipe
        FOREIGN KEY (recipe_id)
        REFERENCES recipe(id)
        ON DELETE CASCADE,

    CONSTRAINT chk_recipe_ingredient_quantity
        CHECK (quantity IS NULL OR quantity > 0)
);