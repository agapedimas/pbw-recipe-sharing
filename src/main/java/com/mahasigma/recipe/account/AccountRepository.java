package com.mahasigma.recipe.account;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Repository;

@Repository
public class AccountRepository {
    private final JdbcTemplate jdbcTemplate;
    private final PasswordEncoder passwordEncoder;

    public AccountRepository(JdbcTemplate jdbcTemplate, PasswordEncoder passwordEncoder) {
        this.jdbcTemplate = jdbcTemplate;
        this.passwordEncoder = passwordEncoder;
    }

    public Account findByUsername(String username) {
        List<Account> accounts = jdbcTemplate.query(
                "SELECT id, name, password, username, email, phone, bio, picture, role "
                        + "FROM account WHERE LOWER(username) = LOWER(?)",
                this::mapRowToAccount, username);
        return accounts.isEmpty() ? null : accounts.get(0);
    }

    public boolean usernameOrEmailExists(String username, String email) {
        Boolean exists = jdbcTemplate.queryForObject(
                "SELECT EXISTS (SELECT 1 FROM account "
                        + "WHERE LOWER(username) = LOWER(?) OR LOWER(email) = LOWER(?))",
                Boolean.class, username, email);
        return Boolean.TRUE.equals(exists);
    }

    public int register(Account account) {
        String sql = "INSERT INTO account (name, password, username, email, phone, bio, picture, role) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, 'user')";
        return jdbcTemplate.update(sql,
                account.getName(), passwordEncoder.encode(account.getPassword()),
                account.getUsername(), account.getEmail(), account.getPhone(),
                account.getBio(), account.getPicture());
    }

    public List<Account> findAccounts(String keyword, String sortBy,
            boolean ascending, int page, int pageSize) {
        String sortColumn = "name".equals(sortBy) ? "name" : "username";
        int offset = Math.max(0, (page - 1) * pageSize);
        String sql = "SELECT id, name, username, email, phone, bio, picture, role "
                + "FROM account WHERE LOWER(username) LIKE LOWER(?) OR LOWER(name) LIKE LOWER(?) "
                + "ORDER BY " + sortColumn + " " + (ascending ? "ASC" : "DESC")
                + " LIMIT ? OFFSET ?";
        String pattern = "%" + (keyword == null ? "" : keyword) + "%";
        return jdbcTemplate.query(sql, this::mapRowToAccount, pattern, pattern, pageSize, offset);
    }

    public int countAccounts(String keyword) {
        String pattern = "%" + (keyword == null ? "" : keyword) + "%";
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM account "
                        + "WHERE LOWER(username) LIKE LOWER(?) OR LOWER(name) LIKE LOWER(?)",
                Integer.class, pattern, pattern);
        return count == null ? 0 : count;
    }

    public int deleteById(Integer id) {
        return jdbcTemplate.update("DELETE FROM account WHERE id = ?", id);
    }

    private Account mapRowToAccount(ResultSet resultSet, int rowNum) throws SQLException {
        Account account = new Account();
        account.setId(resultSet.getInt("id"));
        account.setName(resultSet.getString("name"));
        account.setUsername(resultSet.getString("username"));
        account.setEmail(resultSet.getString("email"));
        account.setPhone(resultSet.getString("phone"));
        account.setBio(resultSet.getString("bio"));
        account.setPicture(resultSet.getBytes("picture"));
        account.setRole(resultSet.getString("role"));
        try {
            account.setPassword(resultSet.getString("password"));
        } catch (SQLException ignored) {
            // Admin account lists do not select the password column.
        }
        return account;
    }
}
