package com.mahasigma.recipe.recipe;

import com.mahasigma.recipe.account.AccountRepository;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Objects;
import java.util.Collections;
import java.util.ArrayList;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.mahasigma.recipe.category.Category;
import com.mahasigma.recipe.category.CategoryRepository;

@Repository
public class RecipeRepository {
    private final AccountRepository accountRepository;
    private final JdbcTemplate jdbcTemplate;
    private final CategoryRepository categoryRepository;

    public RecipeRepository(JdbcTemplate jdbcTemplate, CategoryRepository categoryRepository, AccountRepository accountRepository) {
        this.jdbcTemplate = jdbcTemplate;
        this.categoryRepository = categoryRepository;
        this.accountRepository = accountRepository;
    }

    private Recipe mapRowToRecipe(ResultSet rs, int rowNum) throws SQLException {
        Recipe recipe = new Recipe();
        recipe.setId(rs.getInt("id"));
        recipe.setAccountId(rs.getInt("account_id"));
        recipe.setTitle(rs.getString("title"));
        recipe.setPicture(rs.getBytes("picture"));
        recipe.setDescription(rs.getString("description"));
        recipe.setInstructions(rs.getString("instructions"));
        return recipe;
    }

    private List<Category> findCategoriesByRecipeId(Integer recipeId) {
        String sql = "SELECT c.id, c.name\n"
                + "FROM category c\n"
                + "JOIN recipe_category rc ON rc.category_id = c.id\n"
                + "WHERE rc.recipe_id = ?\n"
                + "ORDER BY c.name ASC";
        return jdbcTemplate.query(sql, categoryRepository::mapRowToCategory, recipeId);
    }

    private List<RecipeIngredient> findIngredientsByRecipeId(Integer recipeId) {
        String sql = "SELECT recipe_id, name, quantity, unit, notes "
                + "FROM recipe_ingredient WHERE recipe_id = ? ORDER BY name ASC";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            java.math.BigDecimal quantity = rs.getBigDecimal("quantity");
            if (quantity != null && quantity.stripTrailingZeros().scale() <= 0) {
                quantity = quantity.setScale(0);
            }
            return new RecipeIngredient(
                    rs.getInt("recipe_id"),
                    rs.getString("name"),
                    quantity,
                    rs.getString("unit"),
                    rs.getString("notes"));
        }, recipeId);
    }

    private void loadRelationships(Recipe recipe) {
        recipe.setCategories(findCategoriesByRecipeId(recipe.getId()));
        recipe.setIngredients(findIngredientsByRecipeId(recipe.getId()));
        recipe.setAccount(accountRepository.findByAccountId(recipe.getAccountId()));
    }

    private void insertRecipeCategories(Integer recipeId, List<Category> categories) {
        if (categories == null) {
            return;
        }
        String sql = "INSERT INTO recipe_category (recipe_id, category_id) VALUES (?, ?)";
        for (Category category : categories) {
            if (category != null && category.getId() != null) {
                jdbcTemplate.update(sql, recipeId, category.getId());
            }
        }
    }

    private void insertRecipeIngredients(Integer recipeId, List<RecipeIngredient> ingredients) {
        if (ingredients == null) {
            return;
        }
        String sql = "INSERT INTO recipe_ingredient (recipe_id, name, quantity, unit, notes) "
                + "VALUES (?, ?, ?, ?, ?)";
        for (RecipeIngredient ingredient : ingredients) {
            if (ingredient != null && ingredient.getName() != null && !ingredient.getName().isBlank()) {
                jdbcTemplate.update(sql,
                        recipeId,
                        ingredient.getName().trim(),
                        ingredient.getQuantity(),
                        ingredient.getUnit(),
                        ingredient.getNotes());
            }
        }
    }

    public List<Recipe> findAll() {
        return findRecipes("", true, 1, Integer.MAX_VALUE);
    }

    public List<Recipe> findRecipes(String keyword, boolean ascending, int page, int pageSize) {
        return findRecipes(keyword, (List<Integer>) null, null, ascending, page, pageSize); 
    }

    public List<Recipe> findRecipes(String keyword, Integer categoryId,
            boolean ascending, int page, int pageSize) {
        return findRecipes(keyword, categoryId == null ? null : List.of(categoryId), null, ascending, page, pageSize);
    }

    public List<Recipe> findRecipes(String keyword, List<Integer> categoryIds, 
            boolean ascending, int page, int pageSize) {
        return findRecipes(keyword, categoryIds, null, ascending, page, pageSize);
    }

    public List<Recipe> findRecipesByAccountId(int accountId, boolean ascending, int page, int pageSize) {
        return findRecipes(null, (List<Integer>) null, accountId, ascending, page, pageSize); 
    }

    public List<Recipe> findRecipes(String keyword, Integer categoryId, Integer accountId, 
            boolean ascending, int page, int pageSize) {
        return findRecipes(keyword, categoryId == null ? null : List.of(categoryId), accountId, ascending, page, pageSize);
    }

    public List<Recipe> findRecipes(String keyword, List<Integer> categoryIds, Integer accountId,
            boolean ascending, int page, int pageSize) {
        int offset = Math.max(0, (page - 1) * pageSize);
        String pattern = "%" + (keyword == null ? "" : keyword) + "%"; 

        List<Integer> validCategoryIds = (categoryIds == null) 
                ? List.of()
                : categoryIds.stream().filter(Objects::nonNull).distinct().toList();

        List<Object> params = new ArrayList<>(); 
        params.add(pattern);
        params.add(pattern);

        String categoryCondition = ""; 
        if (!validCategoryIds.isEmpty()) {
            String placeholders = String.join(", ", Collections.nCopies(validCategoryIds.size(), "?"));
            categoryCondition = """
                    AND (
                        SELECT COUNT(DISTINCT rc.category_id)
                        FROM recipe_category rc
                        WHERE rc.recipe_id = r.id AND rc.category_id IN (%s)
                    ) = ?
                    """.formatted(placeholders); 
            params.addAll(validCategoryIds);
            params.add(validCategoryIds.size());
        }
        params.add(accountId); 
        params.add(accountId);
        params.add(pageSize);
        params.add(offset);

        String sql = 
            """
                SELECT
                    r.id, 
                    r.account_id,
                    r.title, 
                    r.picture, 
                    r.description, 
                    r.instructions
                FROM 
                    recipe r
                WHERE 
                    (
                        LOWER(r.title) LIKE LOWER(?) OR 
                        LOWER(COALESCE(r.description, '')) LIKE LOWER(?)
                    )
                    %s
                    AND (
                        CAST(? AS INTEGER) IS NULL OR r.account_id = ?
                    )
                ORDER BY 
                    r.title %s
                LIMIT ? 
                OFFSET ?
            """.formatted(categoryCondition, ascending ? "ASC" : "DESC"); 

        List<Recipe> recipes = jdbcTemplate.query(sql, this::mapRowToRecipe, params.toArray()); 
        recipes.forEach(this::loadRelationships);
        return recipes;
    }

    public Recipe findById(Integer id) {
        String sql = 
            """
                SELECT 
                    id, 
                    account_id,
                    title, 
                    picture, 
                    description, 
                    instructions
                FROM
                    recipe
                WHERE
                    id = ?
            """;
        List<Recipe> recipes = jdbcTemplate.query(sql, this::mapRowToRecipe, id);
        if (recipes.isEmpty()) {
            return null;
        }
        Recipe recipe = recipes.get(0);
        loadRelationships(recipe);
        return recipe;
    }

    public List<Recipe> findByAccountId(Integer accountId) {
        String sql = 
            """
                SELECT 
                    id, 
                    account_id,
                    title, 
                    picture, 
                    description, 
                    instructions
                FROM
                    recipe
                WHERE
                    account_id = ?
                ORDER BY
                    title ASC
            """;
        List<Recipe> recipes = jdbcTemplate.query(sql, this::mapRowToRecipe, accountId);
        recipes.forEach(this::loadRelationships);
        return recipes;
    }

    @Transactional
    public int insert(Recipe recipe) {
        String sql = "INSERT INTO recipe (account_id, title, picture, description, instructions)\n"
                + "VALUES (?, ?, ?, ?, ?) RETURNING id";
        Integer newId = jdbcTemplate.queryForObject(sql, Integer.class,
                recipe.getAccountId(), recipe.getTitle(), recipe.getPicture(),
                recipe.getDescription(), recipe.getInstructions());
        if (newId == null) {
            return 0;
        }
        recipe.setId(newId);
        insertRecipeCategories(newId, recipe.getCategories());
        insertRecipeIngredients(newId, recipe.getIngredients());
        return 1;
    }

    @Transactional
    public int update(Recipe recipe) {
        String sql = "UPDATE recipe\n"
                + "SET account_id = ?, title = ?, picture = ?, description = ?, instructions = ?\n"
                + "WHERE id = ?";
        int affected = jdbcTemplate.update(sql,
                recipe.getAccountId(), recipe.getTitle(), recipe.getPicture(),
                recipe.getDescription(), recipe.getInstructions(), recipe.getId());
        if (affected == 0) {
            return 0;
        }
        jdbcTemplate.update("DELETE FROM recipe_category WHERE recipe_id = ?", recipe.getId());
        jdbcTemplate.update("DELETE FROM recipe_ingredient WHERE recipe_id = ?", recipe.getId());
        insertRecipeCategories(recipe.getId(), recipe.getCategories());
        insertRecipeIngredients(recipe.getId(), recipe.getIngredients());
        return affected;
    }

    public int deleteById(Integer id) {
        return jdbcTemplate.update("DELETE FROM recipe WHERE id = ?", id);
    }

    public List<Recipe> searchByTitle(String keyword) {
        return findRecipes(keyword, true, 1, Integer.MAX_VALUE);
    }

    public int count(String keyword) {
        return count(keyword, (List<Integer>) null); 
    }

    public int count(String keyword, Integer categoryId) {
        return count(keyword, categoryId == null ? null : List.of(categoryId), null); 
    }

    public int count(String keyword, List<Integer> categoryIds) { 
        return count(keyword, categoryIds, null);
    }

    public int count(String keyword, Integer categoryId, Integer accountId) { 
        return count(keyword, categoryId == null ? null : List.of(categoryId), accountId);
    }

    public int count(String keyword, List<Integer> categoryIds, Integer accountId) { 
        String pattern = "%" + (keyword == null ? "" : keyword) + "%"; 

        List<Integer> validCategoryIds = (categoryIds == null) 
                ? List.of()
                : categoryIds.stream().filter(Objects::nonNull).distinct().toList();

        List<Object> params = new ArrayList<>(); 
        params.add(pattern);
        params.add(pattern);

        String categoryCondition = ""; 
        if (!validCategoryIds.isEmpty()) {
            String placeholders = String.join(", ", Collections.nCopies(validCategoryIds.size(), "?"));
            categoryCondition = """
                    AND (
                        SELECT COUNT(DISTINCT rc.category_id)
                        FROM recipe_category rc
                        WHERE rc.recipe_id = r.id AND rc.category_id IN (%s)
                    ) = ?
                    """.formatted(placeholders); 
            params.addAll(validCategoryIds);
            params.add(validCategoryIds.size()); 
        }

        params.add(accountId); 
        params.add(accountId);

        String sql = """
                SELECT COUNT(*) FROM recipe r
                WHERE (LOWER(r.title) LIKE LOWER(?) OR LOWER(COALESCE(r.description, '')) LIKE LOWER(?))
                %s
                AND (CAST(? AS INTEGER) IS NULL OR r.account_id = ?)
                """.formatted(categoryCondition); 

        Integer total = jdbcTemplate.queryForObject(sql, Integer.class, params.toArray()); 
        return total == null ? 0 : total;
    }

    public int count() {
        return count("");
    }
}