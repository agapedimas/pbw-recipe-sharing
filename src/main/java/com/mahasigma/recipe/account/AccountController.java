package com.mahasigma.recipe.account;

import java.net.URI;
import java.security.Principal;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class AccountController {
    private final AccountRepository accountRepository;

    public AccountController(AccountRepository accountRepository) {
        this.accountRepository = accountRepository;
    }

    @GetMapping("/signup")
    public String showSignUp(Model model) {
        model.addAttribute("account", new Account());
        return "pages/signup";
    }

    @PostMapping("/signup")
    public String signUp(@Valid @ModelAttribute("account") Account account,
            BindingResult bindingResult, Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("formError", "Check the account fields and password requirements.");
            return "pages/signup";
        }
        if (!bindingResult.hasErrors()
                && accountRepository.usernameOrEmailExists(account.getUsername(), account.getEmail())) {
            model.addAttribute("formError", "Username or email is already registered.");
        }
        if (model.containsAttribute("formError")) {
            return "pages/signup";
        }

        accountRepository.signUp(account);
        return "redirect:/signin?registered";
    }

    @GetMapping("/signin")
    public String signInPage(@RequestParam(required = false) String error,
            @RequestParam(required = false) String logout,
            @RequestParam(required = false) String registered,
            Model model) {
        model.addAttribute("loginError", error != null);
        model.addAttribute("loggedOut", logout != null);
        model.addAttribute("registered", registered != null);
        return "pages/signin";
    }

    // Admin Route
    @GetMapping("/admin/home")
    @PreAuthorize("hasRole('ADMIN')")
    public String adminHomePage() {
        return "pages/admin/home";
    }

    @GetMapping("/admin/accounts")
    @PreAuthorize("hasRole('ADMIN')")
    public String showAccounts(@RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "username") String sortBy,
            @RequestParam(defaultValue = "true") boolean ascending,
            @RequestParam(defaultValue = "1") int page,
            Model model) {
        int pageSize = 10;
        int totalAccounts = accountRepository.countAccounts(keyword);
        int totalPages = (int) Math.ceil((double) totalAccounts / pageSize);
        page = totalPages == 0 ? 1 : Math.max(1, Math.min(page, totalPages));
        String safeSortBy = "name".equals(sortBy) ? "name" : "username";
        model.addAttribute("accounts", accountRepository.findAccounts(keyword, safeSortBy, ascending, page, pageSize));
        model.addAttribute("keyword", keyword);
        model.addAttribute("sortBy", safeSortBy);
        model.addAttribute("ascending", ascending);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalAccounts", totalAccounts);
        return "pages/admin/accounts";
    }

    @PostMapping("/admin/accounts/{id}/delete")
    @PreAuthorize("hasRole('ADMIN')")
    public String deleteAccount(@PathVariable Integer id) {
        accountRepository.deleteById(id);
        return "redirect:/admin/accounts";
    }

    @GetMapping("/user/profile/{username}")
    @PreAuthorize("hasRole('USER')")
    public String viewUserProfile(
        @PathVariable String username,
        Model model
    ) {
        Account account = accountRepository.findByUsername(username);
        if (account == null) {
            return "redirect:/user/home";
        }
        model.addAttribute(account);
        return "pages/profile";
    }

    @GetMapping("/user/profile/{username}/edit")
    @PreAuthorize("hasRole('USER')")
    public String editUserProfile(
        @PathVariable String username,
        Principal principal,
        Model model
    ) {
        Account account = currentAccount(principal);
        if (account.getUsername().equals(username) == false) {
            return "redirect:/user/profile/" + account.getUsername() + "/edit";
        }
        model.addAttribute(account);
        return "pages/profile-edit";
    }

    @GetMapping("/admin/profile")
    @PreAuthorize("hasRole('ADMIN')")
    public String viewAdminProfile(
        Principal principal,
        Model model
    ) {
        Account account = currentAccount(principal);
        model.addAttribute(account);
        return "pages/profile";
    }

    @GetMapping("/admin/profile/edit")
    @PreAuthorize("hasRole('ADMIN')")
    public String editAdminProfile(
        @PathVariable String username,
        Principal principal,
        Model model
    ) {
        Account account = currentAccount(principal);
        model.addAttribute(account);
        return "pages/profile-edit";
    }

    //mengambil data akun 
    private Account currentAccount(Principal principal) {
        return accountRepository.findByUsername(principal.getName());
    }

    @GetMapping("/pp/{id}")
    public ResponseEntity<byte[]> getProfilePicture(@PathVariable Integer id) {
        Account account = accountRepository.findByAccountId(id);
        byte[] picture = account.getPicture();

        if (picture == null || picture.length == 0) {
            return ResponseEntity.status(HttpStatus.FOUND)
                .location(URI.create("/assets/default-pp.png"))
                .build();
        }

        return ResponseEntity.ok()
            .contentType(MediaType.IMAGE_PNG)
            .body(picture);
    }
}
