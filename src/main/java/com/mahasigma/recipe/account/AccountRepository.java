package com.mahasigma.recipe.account;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Repository;

@Repository
public class AccountRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;
    @Autowired
    private PasswordEncoder passwordEncoder;

    public boolean signUp(Account account) {
        try {
            account.setPassword(passwordEncoder.encode(account.getPassword()));
            String sql = "INSERT INTO account (name, password, username, email, phone, role) VALUES (?, ?, ?, ?, ?,'user')";
            jdbcTemplate.update(sql, account.getName(), account.getPassword(), account.getUsername(),
                    account.getEmail(), account.getPhone());
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public Account signIn(String username, String password) {
        // Query to find by Username
        Account account = findByUsername(username);

        if (account == null) {
            return null;
        }
        // Check password
        if (!passwordEncoder.matches(password, account.getPassword())) {
            return null;
        }

        return account;
    }

    public Account findByAccountId(int accountId) {
        // Query to find by account ID
        String sql = "SELECT * FROM account WHERE id = ? LIMIT 1";
        List<Account> results = jdbcTemplate.query(sql, this::mapRowToAccount, accountId);
        Optional<Account> optionalAccount = results.size() == 0 ? Optional.empty() : Optional.of(results.get(0));

        if (optionalAccount.isEmpty()) {
            return null;
        }

        Account account = optionalAccount.get();
        return account;
    }

    public Account findByUsername(String username) {
        // Query to find by Username
        String sql = "SELECT * FROM account WHERE username = ?";
        List<Account> results = jdbcTemplate.query(sql, this::mapRowToAccount, username);
        Optional<Account> optionalAccount = results.size() == 0 ? Optional.empty() : Optional.of(results.get(0));

        if (optionalAccount.isEmpty()) {
            return null;
        }

        Account account = optionalAccount.get();
        return account;
    }

    public boolean profileUsernameOrEmailExists(String username, String email, int accountId) {
        Boolean exists = jdbcTemplate.queryForObject(
                "SELECT EXISTS (SELECT 1 FROM account "
                        + "WHERE id <> ? AND (LOWER(username) = LOWER(?) OR LOWER(email) = LOWER(?)))",
                Boolean.class, accountId, username, email);
        return Boolean.TRUE.equals(exists);
    }

    public int updateProfile(int accountId, String name, String username,
            String email, String phone, String bio, byte[] picture) {
        return jdbcTemplate.update(
                "UPDATE account SET name = ?, username = ?, email = ?, phone = ?, bio = ?, picture = ? WHERE id = ?",
                name, username, email, phone, bio, picture, accountId);
    }

    public boolean usernameOrEmailExists(String username, String email) {
        Boolean exists = jdbcTemplate.queryForObject(
                "SELECT EXISTS (SELECT 1 FROM account "
                        + "WHERE LOWER(username) = LOWER(?) OR LOWER(email) = LOWER(?))",
                Boolean.class, username, email);
        return Boolean.TRUE.equals(exists);
    }

    public List<Account> findAccounts(String keyword, String sortBy,
            boolean ascending, int page, int pageSize) {
        String sortColumn = "name".equals(sortBy) ? "name" : "username";
        int offset = Math.max(0, (page - 1) * pageSize);
        String sql = "SELECT id, name, username, email, phone, bio, picture, role "
                + "FROM account WHERE LOWER(role) = 'user' AND (LOWER(username) LIKE LOWER(?) OR LOWER(name) LIKE LOWER(?)) "
                + "ORDER BY " + sortColumn + " " + (ascending ? "ASC" : "DESC")
                + " LIMIT ? OFFSET ?";
        String pattern = "%" + (keyword == null ? "" : keyword) + "%";
        return jdbcTemplate.query(sql, this::mapRowToAccount, pattern, pattern, pageSize, offset);
    }

    public int countAccounts(String keyword) {
        String pattern = "%" + (keyword == null ? "" : keyword) + "%";
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM account "
                        + "WHERE LOWER(role) = 'user' AND (LOWER(username) LIKE LOWER(?) OR LOWER(name) LIKE LOWER(?)) ",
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
