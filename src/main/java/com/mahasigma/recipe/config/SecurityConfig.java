package com.mahasigma.recipe.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

import com.mahasigma.recipe.account.Account;
import com.mahasigma.recipe.account.AccountRepository;

@Configuration
@EnableMethodSecurity
public class SecurityConfig {
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public UserDetailsService userDetailsService(AccountRepository accountRepository) {
        return username -> {
            Account account = accountRepository.findByUsername(username);
            if (account == null) {
                throw new UsernameNotFoundException("Account not found");
            }
            return User.withUsername(account.getUsername())
                    .password(account.getPassword())
                    .roles(account.getRole().toUpperCase())
                    .build();
        };
    }

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http, RoleBasedSignInHandler roleBasedSignInHandler)
            throws Exception {
        http.authorizeHttpRequests(authorize -> authorize
                .requestMatchers(HttpMethod.GET, "/recipes/new", "/recipes/*/edit").hasRole("USER")
                .requestMatchers(HttpMethod.GET, "/", "/signin", "/signup", "/home", "/about", "/search",
                        "/css/**", "/js/**", "/assets/**", "/fonts/**", "/categories/**",
                        "/recipes", "/recipes/*")
                .permitAll()
                .requestMatchers(HttpMethod.POST, "/recipes", "/recipes/*", "/recipes/*/delete")
                .hasRole("USER")
                .requestMatchers("/user/**").hasRole("USER")
                .requestMatchers("/admin/**").hasRole("ADMIN")
                .anyRequest().permitAll())
                .formLogin(form -> form
                        .loginPage("/signin")
                        .loginProcessingUrl("/signin")
                        .successHandler(roleBasedSignInHandler)
                        .failureUrl("/signin?error")
                        .permitAll())
                .logout(logout -> logout
                        .logoutUrl("/signout")
                        .logoutSuccessUrl("/signin?signout")
                        .permitAll());
        return http.build();
    }
}
