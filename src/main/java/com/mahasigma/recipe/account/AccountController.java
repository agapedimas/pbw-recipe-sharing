package com.mahasigma.recipe.account;

import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.URI;
import java.security.Principal;
import java.util.List;

import javax.imageio.ImageIO;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.mahasigma.recipe.recipe.Recipe;
import com.mahasigma.recipe.recipe.RecipeController;
import com.mahasigma.recipe.recipe.RecipeRepository;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class AccountController {
    private final AccountRepository accountRepository;
    private final RecipeRepository recipeRepository;

    public AccountController(AccountRepository accountRepository, RecipeRepository recipeRepository) {
        this.accountRepository = accountRepository;
        this.recipeRepository = recipeRepository;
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
        
        var recipes = recipeRepository.findRecipes(null, List.of(), account.getId(), true, 1, 100);
        model.addAttribute("recipes", recipes);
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
        model.addAttribute("account", account);
        model.addAttribute("profile", new ProfileForm(account));
        return "pages/profile-edit";
    }

    @PostMapping("/user/profile/{username}/edit")
    @PreAuthorize("hasRole('USER')")
    public String updateUserProfile(
            @PathVariable String username,
            @Valid @ModelAttribute("profile") ProfileForm profile,
            BindingResult bindingResult,
            @RequestParam(name = "pictureFile", required = false) MultipartFile pictureFile,
            Principal principal,
            HttpSession session,
            Model model) {
        Account account = currentAccount(principal);

        
        return saveProfile(profile, bindingResult, pictureFile, account, model, false, session);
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
    public String editAdminProfile(Principal principal, Model model) {
        Account account = currentAccount(principal);
        model.addAttribute("account", account);
        model.addAttribute("profile", new ProfileForm(account));
        return "pages/profile-edit";
    }

    @PostMapping("/admin/profile/edit")
    @PreAuthorize("hasRole('ADMIN')")
    public String updateAdminProfile(
            @Valid @ModelAttribute("profile") ProfileForm profile,
            BindingResult bindingResult,
            @RequestParam(name = "pictureFile", required = false) MultipartFile pictureFile,
            Principal principal,
            HttpSession session,
            Model model) {
        Account account = currentAccount(principal);
        return saveProfile(profile, bindingResult, pictureFile, account, model, true, session);
    }

    private String saveProfile(ProfileForm profile, BindingResult bindingResult,
            MultipartFile pictureFile, Account account, Model model, boolean admin, HttpSession session) {
        byte[] picture = account.getPicture();
        String formError = null;

        if (accountRepository.profileUsernameOrEmailExists(
                profile.getUsername() == null ? "" : profile.getUsername().trim(),
                profile.getEmail() == null ? "" : profile.getEmail().trim(), account.getId())) {
            formError = "That username or email is already in use.";
        }

        if (pictureFile != null && !pictureFile.isEmpty()) {
            if (pictureFile.getSize() > 5 * 1024 * 1024) {
                formError = "Profile picture must be 5 MB or smaller.";
            } 
            else {
                try {
                    byte[] uploadedPicture = normalizeProfilePicture(pictureFile);
                    if (uploadedPicture == null) {
                        formError = "Choose a valid PNG, JPEG, or GIF image.";
                    } 
                    else {
                        picture = uploadedPicture;
                    }
                } 
                catch (IOException e) {
                    formError = "Could not read the uploaded profile picture.";
                }
            }
        }

        if (bindingResult.hasErrors() || formError != null) {
            account.setPicture(picture);
            model.addAttribute("account", account);
            if (formError != null) {
                model.addAttribute("formError", formError);
            }
            return "pages/profile-edit";
        }

        String name = profile.getName().trim();
        String username = profile.getUsername().trim();
        String email = profile.getEmail().trim();
        String phone = profile.getPhone().trim();
        String bio = profile.getBio() == null || profile.getBio().isBlank() ? null : profile.getBio().trim();
        accountRepository.updateProfile(account.getId(), name, username, email, phone, bio, picture);
        refreshLoginUsername(username, account, session);
        return admin ? "redirect:/admin/profile" : "redirect:/user/profile/" + username;
    }

    private void refreshLoginUsername(String username, Account account, HttpSession session) {
        Authentication current = SecurityContextHolder.getContext().getAuthentication();
        UserDetails userDetails = User.withUsername(username)
                .password(account.getPassword())
                .authorities(current.getAuthorities())
                .build();
        Authentication updated = new UsernamePasswordAuthenticationToken(
                userDetails, current.getCredentials(), userDetails.getAuthorities());
        SecurityContext context = SecurityContextHolder.createEmptyContext();
        context.setAuthentication(updated);
        SecurityContextHolder.setContext(context);
        session.setAttribute(HttpSessionSecurityContextRepository.SPRING_SECURITY_CONTEXT_KEY, context);
    }

    private byte[] normalizeProfilePicture(MultipartFile file) throws IOException {
        try (var input = file.getInputStream(); var output = new ByteArrayOutputStream()) {
            BufferedImage image = ImageIO.read(input);
            if (image == null || !ImageIO.write(image, "png", output)) {
                return null;
            }
            return output.toByteArray();
        }
    }

    //mengambil data akun 
    private Account currentAccount(Principal principal) {
        return accountRepository.findByUsername(principal.getName());
    }

    @GetMapping("/pp/{id}")
    public ResponseEntity<byte[]> getProfilePicture(@PathVariable Integer id) {
        Account account = accountRepository.findByAccountId(id);
        byte[] picture = account == null ? null : account.getPicture();
        if (picture == null || picture.length == 0) {
            return ResponseEntity.status(HttpStatus.FOUND)
                .location(URI.create("/assets/default-pp.png"))
                .build();
        }

        return ResponseEntity.ok()
            .header("Cache-Control", "public, max-age=3600")
            .contentType(MediaType.IMAGE_PNG)
            .body(picture);
    }
}
