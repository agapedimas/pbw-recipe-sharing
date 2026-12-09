package com.mahasigma.recipe.recipe;

import java.io.IOException;
import java.security.Principal;
import java.util.ArrayList;
import java.util.List;

import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.mahasigma.recipe.account.Account;
import com.mahasigma.recipe.account.AccountRepository;
import com.mahasigma.recipe.category.Category;
import com.mahasigma.recipe.category.CategoryRepository;

import jakarta.validation.Valid;

@Controller
public class RecipeController {
    private final RecipeRepository recipeRepository;
    private final CategoryRepository categoryRepository;
    private final AccountRepository accountRepository;

    public RecipeController(RecipeRepository recipeRepository, CategoryRepository categoryRepository,
            AccountRepository accountRepository) {
        this.recipeRepository = recipeRepository;
        this.categoryRepository = categoryRepository;
        this.accountRepository = accountRepository;
    }

    private void addRecipeData(Model model, String keyword, Integer categoryId,
            boolean ascending, int page) {
        int pageSize = 5;
        int totalRecipes = recipeRepository.count(keyword, categoryId);
        int totalPages = (int) Math.ceil((double) totalRecipes / pageSize);
        page = totalPages < 1 ? 1 : Math.max(1, Math.min(page, totalPages));
        model.addAttribute("recipes", recipeRepository.findRecipes(keyword, categoryId, ascending, page, pageSize));
        model.addAttribute("keyword", keyword);
        model.addAttribute("ascending", ascending);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalRecipes", totalRecipes);
        model.addAttribute("selectedCategoryId", categoryId);
    }

    private void addRecipeFormData(Model model, Recipe recipe, List<Integer> selectedCategoryIds,
            boolean editing, String formError) {
        model.addAttribute("recipe", recipe);
        model.addAttribute("categories", categoryRepository.findAll());
        model.addAttribute("selectedCategoryIds", selectedCategoryIds == null ? List.of() : selectedCategoryIds);
        model.addAttribute("editing", editing);
        if (formError != null) {
            model.addAttribute("formError", formError);
        }
    }

    private List<Category> toCategories(List<Integer> categoryIds) {
        List<Category> categories = new ArrayList<>();
        if (categoryIds != null) {
            for (Integer categoryId : categoryIds) {
                if (categoryId != null) {
                    categories.add(new Category(categoryId, null, null));
                }
            }
        }
        return categories;
    }

    private Account currentAccount(Principal principal) {
        return accountRepository.findByUsername(principal.getName());
    }

    private boolean ownsRecipe(Recipe recipe, Account account) {
        return recipe != null && account != null && recipe.getAccountId().equals(account.getId());
    }

    @GetMapping("/recipes")
    public String showRecipes(@RequestParam(defaultValue = "") String keyword,
            @RequestParam(required = false) Integer categoryId,
            @RequestParam(defaultValue = "true") boolean ascending,
            @RequestParam(defaultValue = "1") int page,
            Model model) {
        addRecipeData(model, keyword, categoryId, ascending, page);
        return "pages/user/recipes";
    }

    @GetMapping("/recipes/{recipeId}")
    public String showRecipe(@PathVariable Integer recipeId, Principal principal, Model model) {
        Recipe recipe = recipeRepository.findById(recipeId);
        if (recipe == null) {
            return "redirect:/recipes";
        }
        model.addAttribute("recipe", recipe);
        model.addAttribute("canEditRecipe", principal != null && ownsRecipe(recipe, currentAccount(principal)));
        return "pages/user/recipe-view";
    }

    @GetMapping("/recipes/new")
    @PreAuthorize("hasRole('USER')")
    public String newRecipe(Model model) {
        addRecipeFormData(model, new Recipe(), List.of(), false, null);
        return "pages/user/recipe-new";
    }

    @PostMapping("/recipes")
    @PreAuthorize("hasRole('USER')")
    public String createRecipe(@Valid @ModelAttribute("recipe") Recipe recipe,
            BindingResult bindingResult,
            @RequestParam(name = "categoryIds", required = false) List<Integer> categoryIds,
            @RequestParam(name = "pictureFile", required = false) MultipartFile pictureFile,
            Principal principal, Model model) {
        Account account = currentAccount(principal);
        recipe.setAccountId(account.getId());
        recipe.setCategories(toCategories(categoryIds));
        try {
            if (pictureFile != null && !pictureFile.isEmpty()) {
                recipe.setPicture(pictureFile.getBytes());
            }
        } catch (IOException e) {
            addRecipeFormData(model, recipe, categoryIds, false, "Could not read the uploaded photo.");
            return "pages/user/recipe-new";
        }
        if (bindingResult.hasErrors()) {
            addRecipeFormData(model, recipe, categoryIds, false, null);
            return "pages/user/recipe-new";
        }
        recipeRepository.insert(recipe);
        return "redirect:/recipes/" + recipe.getId();
    }

    @GetMapping("/recipes/{recipeId}/edit")
    @PreAuthorize("hasRole('USER')")
    public String editRecipe(@PathVariable Integer recipeId, Principal principal, Model model) {
        Recipe recipe = recipeRepository.findById(recipeId);
        Account account = currentAccount(principal);
        if (!ownsRecipe(recipe, account)) {
            throw new AccessDeniedException("You can only edit your own recipes");
        }
        List<Integer> categoryIds = recipe.getCategories().stream().map(Category::getId).toList();
        addRecipeFormData(model, recipe, categoryIds, true, null);
        return "pages/user/recipe-new";
    }

    @PostMapping("/recipes/{recipeId}")
    @PreAuthorize("hasRole('USER')")
    public String updateRecipe(@PathVariable Integer recipeId,
            @Valid @ModelAttribute("recipe") Recipe recipe,
            BindingResult bindingResult,
            @RequestParam(name = "categoryIds", required = false) List<Integer> categoryIds,
            @RequestParam(name = "pictureFile", required = false) MultipartFile pictureFile,
            Principal principal, Model model) {
        Recipe existing = recipeRepository.findById(recipeId);
        Account account = currentAccount(principal);
        if (!ownsRecipe(existing, account)) {
            throw new AccessDeniedException("You can only edit your own recipes");
        }
        recipe.setId(recipeId);
        recipe.setAccountId(existing.getAccountId());
        recipe.setCategories(toCategories(categoryIds));
        if (pictureFile == null || pictureFile.isEmpty()) {
            recipe.setPicture(existing.getPicture());
        } else {
            try {
                recipe.setPicture(pictureFile.getBytes());
            } catch (IOException e) {
                addRecipeFormData(model, recipe, categoryIds, true, "Could not read the uploaded photo.");
                return "pages/user/recipe-new";
            }
        }
        if (bindingResult.hasErrors()) {
            addRecipeFormData(model, recipe, categoryIds, true, null);
            return "pages/user/recipe-new";
        }
        recipeRepository.update(recipe);
        return "redirect:/recipes/" + recipeId;
    }

    @PostMapping("/recipes/{recipeId}/delete")
    @PreAuthorize("hasRole('USER')")
    public String deleteRecipe(@PathVariable Integer recipeId, Principal principal) {
        Recipe recipe = recipeRepository.findById(recipeId);
        if (!ownsRecipe(recipe, currentAccount(principal))) {
            throw new AccessDeniedException("You can only delete your own recipes");
        }
        recipeRepository.deleteById(recipeId);
        return "redirect:/recipes";
    }
}
