package com.mahasigma.recipe.category;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class CategoryRepository {
    private final JdbcTemplate jdbcTemplate;

    public CategoryRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Category> findAll() {
        String sql = "SELECT id, name\n" +
                "FROM category\n" +
                "ORDER BY name ASC";

        List<Category> list = jdbcTemplate.query(sql, this::mapRowToCategory);

        return list;
    }

    public Category mapRowToCategory(ResultSet rs, int rowNum) throws SQLException {
        return new Category(
                rs.getInt("id"),
                rs.getString("name"));
    }

    public Category findByName(String name) {
        List<Category> categories = jdbcTemplate.query(
                "SELECT id, name FROM category WHERE LOWER(name) = LOWER(?)",
                this::mapRowToCategory, name);
        return categories.isEmpty() ? null : categories.get(0);
    }

    public Category findById(Integer id) {
        List<Category> categories = jdbcTemplate.query(
                "SELECT id, name FROM category WHERE id = ?",
                this::mapRowToCategory, id);
        return categories.isEmpty() ? null : categories.get(0);
    }

    // Id pake serial
    public int insert(Category category) {
        String sql = "INSERT INTO category (name)\n" + "VALUES (?)";

        int res = jdbcTemplate.update(sql, category.getName());

        return res;
    }

    // Sudah pakai cascade, saat kategori dihapus, link dengan resep terhapus, tapi
    // resep tetep ada
    public int deleteById(Integer id) {
        String sql = "DELETE FROM category\n" + "WHERE id = ?";

        int res = jdbcTemplate.update(sql, id);

        return res;
    }

    public boolean existsByNameExceptId(String name, Integer id) {
        Boolean exists = jdbcTemplate.queryForObject(
                "SELECT EXISTS (SELECT 1 FROM category "
                        + "WHERE id <> ? AND LOWER(TRIM(REGEXP_REPLACE(name, '[[:space:]]+', ' ', 'g'))) = LOWER(TRIM(REGEXP_REPLACE(?, '[[:space:]]+', ' ', 'g'))))",
                Boolean.class, id, name);
        return Boolean.TRUE.equals(exists);
    }

    public int update(Category category) {
        return jdbcTemplate.update(
                "UPDATE category SET name = ? WHERE id = ?",
                category.getName(), category.getId());
    }

    // Cek agar pas insert tidak ada duplikat, meskipun di db udah di set unik
    // di lower biar engga camelcase, VEGETARIAN = vegetarian
    public boolean existsByName(String name) {
        String sql = "SELECT EXISTS (\n" + "SELECT 1\n" + "FROM category\n"
                + "WHERE LOWER(TRIM(REGEXP_REPLACE(name, '[[:space:]]+', ' ', 'g'))) = LOWER(TRIM(REGEXP_REPLACE(?, '[[:space:]]+', ' ', 'g'))))";

        // return type yang diharapkan boolean, maka Boolean.class
        boolean res = jdbcTemplate.queryForObject(sql, Boolean.class, name);

        return res;
    }

    // Fungsi gabungan search, filter, paginasi
    public List<Category> findCategories(String keyword, boolean ascending, int page, int pageSize) {
        int offset = (page - 1) * pageSize;

        String sql = "SELECT id, name\n" + "FROM category\n" + "WHERE LOWER(name) LIKE LOWER(?)\n" +
                "ORDER BY name " + (ascending ? "ASC" : "DESC") + "\n" + "LIMIT ? OFFSET ?";

        List<Category> list = jdbcTemplate.query(
                sql,
                this::mapRowToCategory,
                "%" + keyword + "%",
                pageSize,
                offset);

        return list;
    }

    public int countCategories(String keyword) {
        String sql = "SELECT COUNT(*)\n" + "FROM category\n" + "WHERE LOWER(name) LIKE LOWER(?)";

        int res = jdbcTemplate.queryForObject(sql, Integer.class, "%" + keyword + "%");

        return res;
    }

    // Konsep: map biar tiap row itu nanti kategori + jumlah resep yang pake
    // kategori ini
    public List<Map<String, Object>> getCategoryStatistics() {
        String sql = "SELECT c.id, c.name, COUNT(rc.recipe_id) AS recipe_count\n" + "FROM category c\n" +
                "LEFT JOIN recipe_category rc ON rc.category_id = c.id\n" + "GROUP BY c.id, c.name\n" +
                "ORDER BY recipe_count DESC, c.name ASC";

        List<Map<String, Object>> list = jdbcTemplate.queryForList(sql);

        return list;
    }
}
