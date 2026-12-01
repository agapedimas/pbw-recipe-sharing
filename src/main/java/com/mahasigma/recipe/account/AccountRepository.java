package com.mahasigma.recipe.account;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;

public class AccountRepository {
    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public boolean addUserAccount(Account account) {
        try {
            account.setPassword(passwordEncoder.encode(account.getPassword()));
            String sql;
            jdbcTemplate.
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
