package com.mahasigma.recipe.category;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository 
public class CategoryRepository {
    private final JdbcTemplate jdbcTemplate;

    public CategoryRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Category> findAll() {
        String sql = "SELECT id, name, description\n" + 
                        "FROM category\n" + 
                        "ORDER BY name ASC";
        
        List<Category> list = jdbcTemplate.query(sql, this::mapRowToCategory);

        return list;
    }

    private Category mapRowToCategory(ResultSet rs, int rowNum) throws SQLException {
        return new Category(
            rs.getInt("id"),
            rs.getString("name"),
            rs.getString("description")
        );
    }

    // Id pake serial, otomatis dibikin database, return int karena si method update jdbc ngebalikin berapa baris yang berhasil diinsert
    public int insert(Category category) {
        String sql = "INSERT INTO category (name, description)\n" + "VALUES (?, ?)";

        int res = jdbcTemplate.update(sql, category.getName(), category.getDescription());

        return res;
    }

    // pake id identitas unik
    // Sudah pakai cascade, saat kategori dihapus, link dengan resep terhapus, tapi resep tetep ada
    public int deleteById(Integer id) {
        String sql = "DELETE FROM category\n" + "WHERE id = ?";

        int res = jdbcTemplate.update(sql, id);

        return res;
    }

    // Cek agar pas insert tidak ada duplikat, meskipun di db udah di set unik
    // di lower biar engga camelcase, VEGETARIAN = vegetarian
    public boolean existsByName(String name) {
        String sql = "SELECT EXISTS (\n" + "SELECT 1\n" + "FROM category\n" + "WHERE LOWER(name) = LOWER(?)\n" + ")";

        // return type yang diharapkan boolean, maka Boolean.class
        boolean res = jdbcTemplate.queryForObject(sql,Boolean.class, name);

        return res;
    }

    public List<Category> searchByName(String keyword) {
        String sql = "SELECT id, name, description\n" + "FROM category\n" + "WHERE LOWER(name) LIKE LOWER(?)\n" + "ORDER BY name ASC";

        // Parameter tambahan, artinya cari kategori yang mengandung kata keyword
        List<Category> list = jdbcTemplate.query(sql, this::mapRowToCategory,"%" + keyword + "%");

        return list;
    }

    // boolean agar tau mau di sort naik atau turun
    public List<Category> findAllSorted(boolean ascending) {
        String sql = "SELECT id, name, description\n" + "FROM category\n" + "ORDER BY name " + (ascending ? "ASC" : "DESC");

        List<Category> list = jdbcTemplate.query(sql, this::mapRowToCategory);

        return list;
    }

    public List<Category> findAllPaginated(int page, int pageSize) {
        int offset = (page - 1) * pageSize;

        String sql = "SELECT id, name, description\n" + "FROM category\n" + "ORDER BY name ASC\n" + "LIMIT(?)\n" + "OFFSET(?)";

        List<Category> list = jdbcTemplate.query(sql, this::mapRowToCategory,pageSize,offset);

        return list;
    }

    public int count() {
        String sql = "SELECT COUNT(*) FROM category";

        int res = jdbcTemplate.queryForObject(sql, Integer.class);

        return res;
    }

    public int countByName(String keyword) {
        String sql = "SELECT COUNT(*)\n" + "FROM category\n" + "WHERE LOWER(name) LIKE LOWER(?)";

        int res = jdbcTemplate.queryForObject(sql, Integer.class, "%" + keyword + "%");

        return res;
    }

    
}
