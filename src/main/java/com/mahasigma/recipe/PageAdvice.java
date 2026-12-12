package com.mahasigma.recipe;

import java.util.List;

import org.springframework.security.authentication.AnonymousAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.mahasigma.recipe.account.Account;
import com.mahasigma.recipe.account.AccountRepository;
import com.mahasigma.recipe.category.Category;
import com.mahasigma.recipe.category.CategoryRepository;

@ControllerAdvice
public class PageAdvice {
    private final CategoryRepository categoryRepository;
    private final AccountRepository accountRepository;

    public PageAdvice(CategoryRepository categoryRepository, AccountRepository accountRepository) {
        this.categoryRepository = categoryRepository;
        this.accountRepository = accountRepository;
    }

    @ModelAttribute("navigationCategories")
    public List<Category> navigationCategories() {
        return categoryRepository.findAll();
    }

    @ModelAttribute("accountId")
    public Integer accountId() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated()
                || authentication instanceof AnonymousAuthenticationToken) {
            return null;
        }
        Account account = accountRepository.findByUsername(authentication.getName());
        return account == null ? null : account.getId();
    }

    @ModelAttribute("accountUsername")
    public String accountUsername() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated()
                || authentication instanceof AnonymousAuthenticationToken) {
            return null;
        }
        Account account = accountRepository.findByUsername(authentication.getName());
        return account == null ? null : account.getUsername();
    }

    @ModelAttribute("accountName")
    public String accountName() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated()
                || authentication instanceof AnonymousAuthenticationToken) {
            return null;
        }
        Account account = accountRepository.findByUsername(authentication.getName());
        return account == null ? null : account.getName();
    }

    @ModelAttribute("signedIn")
    public boolean signedIn() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        return authentication != null && authentication.isAuthenticated()
                && !(authentication instanceof AnonymousAuthenticationToken);
    }

    @ModelAttribute("isAdmin")
    public boolean isAdmin() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        return authentication != null && authentication.getAuthorities().stream()
                .anyMatch(authority -> "ROLE_ADMIN".equals(authority.getAuthority()));
    }
}
