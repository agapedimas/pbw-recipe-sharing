package com.mahasigma.recipe.account;

import org.springframework.security.crypto.password.PasswordEncoder;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.jdbc.core.JdbcTemplate;

@Repository
public class AccountRepository {
    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public boolean signUp(Account account) {
        try {
            account.setPassword(passwordEncoder.encode(account.getPassword()));
            String sql = "INSERT INTO accounts (name, password, username, email, phone, role) VALUES (?, ?, ?, ?, ?,?)";
            jdbcTemplate.update(sql, account.getName(), account.getPassword(), account.getUsername(),
                    account.getEmail(), account.getPhone(), account.getRole());
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public Account signIn(String username, String password) {
        // Query to find by Username
        String sql = "SELECT * FROM accounts WHERE username = ?";
        List<Account> results = jdbcTemplate.query(sql, this::mapRowToAccount, username);
        Optional<Account> optionalAccount = results.size() == 0 ? Optional.empty() : Optional.of(results.get(0));

        // Check existance of the Account
        if (optionalAccount.isEmpty()) {
            return null;
        }

        // Check Password
        Account account = optionalAccount.get();
        if (!passwordEncoder.matches(password, account.getPassword())) {
            return null;
        }

        // If Username and Password matches
        return account;
    }

    private Account mapRowToAccount(ResultSet resultSet, int rowNum) throws SQLException {
        return new Account(
                resultSet.getInt("id"),
                resultSet.getString("name"),
                resultSet.getString("password"),
                resultSet.getString("username"),
                resultSet.getString("email"),
                resultSet.getString("phone"),
                resultSet.getString("bio"),
                resultSet.getBytes("picture"),
                resultSet.getString("role"));
    }
}
