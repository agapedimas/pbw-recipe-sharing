package com.mahasigma.recipe.recipe;

import java.io.IOException;
import java.math.BigDecimal;
import java.security.Principal;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.Objects;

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

    //variable untuk menyimpan repository
    private final RecipeRepository recipeRepository;
    private final CategoryRepository categoryRepository;
    private final AccountRepository accountRepository;


    //constructor 
    public RecipeController(RecipeRepository recipeRepository, CategoryRepository categoryRepository,
            AccountRepository accountRepository) {
        this.recipeRepository = recipeRepository;
        this.categoryRepository = categoryRepository;
        this.accountRepository = accountRepository;
    }


    //method untuk pagination searching sorting dan filter
    public void assignRecipeData(Model model, String keyword, List<Integer> categoryIds,
            boolean ascending, int page, Integer accountId) {
        List<Integer> safeCategoryIds = (categoryIds == null) 
                ? List.of()
                : categoryIds.stream().filter(Objects::nonNull).distinct().toList();
        
        int pageSize = 16;
        int totalRecipes = recipeRepository.count(keyword, safeCategoryIds, accountId);
        int totalPages = (int) Math.ceil((double) totalRecipes / pageSize);
        page = totalPages < 1 ? 1 : Math.max(1, Math.min(page, totalPages));
        model.addAttribute("recipes", recipeRepository.findRecipes(
                keyword, safeCategoryIds, accountId, ascending, page, pageSize));
        model.addAttribute("keyword", keyword);
        model.addAttribute("ascending", ascending);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalRecipes", totalRecipes);
        model.addAttribute("selectedCategoryIds", safeCategoryIds);
        model.addAttribute("categories", categoryRepository.findAll());
    }


    private void addRecipeFormData(Model model, Recipe recipe, List<Integer> selectedCategoryIds,
            boolean editing, String formError) {
        if (recipe.getIngredients() == null || recipe.getIngredients().isEmpty()) {
            recipe.setIngredients(List.of(new RecipeIngredient()));
        }
        model.addAttribute("recipe", recipe);
        model.addAttribute("categories", categoryRepository.findAll());
        model.addAttribute("selectedCategoryIds", selectedCategoryIds == null ? List.of() : selectedCategoryIds);
        model.addAttribute("editing", editing);
        if (formError != null) {
            model.addAttribute("formError", formError);
        }
    }

    //menkonversi dari checkbox ke object list category
    private List<Category> toCategories(List<Integer> categoryIds) {
        List<Category> categories = new ArrayList<>();
        if (categoryIds != null) {
            for (Integer categoryId : categoryIds) {
                if (categoryId != null) {
                    categories.add(new Category(categoryId, null));
                }
            }
        }
        return categories;
    }


    //membuat input menjadi list object recipeingredient
    private List<RecipeIngredient> toIngredients(
            Integer recipeId,
            List<String> names,
            List<BigDecimal> quantities,
            List<String> units,
            List<String> notes) {
        List<RecipeIngredient> ingredients = new ArrayList<>();
        if (names == null) {
            return ingredients;
        }
        //jika pengguna memasukan 2 ingredient yang sama tidak akan error
        Set<String> seenNames = new HashSet<>();
        for (int i = 0; i < names.size(); i++) {
            String ingredientName = names.get(i) == null ? "" : names.get(i).trim();
            if (ingredientName.isEmpty()
                    || !seenNames.add(ingredientName.toLowerCase(Locale.ROOT))) {
                continue;
            }
            BigDecimal quantity = (quantities != null && i < quantities.size()) ? quantities.get(i) : null;
            if (quantity != null && quantity.compareTo(BigDecimal.ZERO) <= 0) {
                quantity = null;
            }
            String unit = (units != null && i < units.size() && units.get(i) != null
                    && !units.get(i).trim().isEmpty()) ? units.get(i).trim() : null;
            String note = (notes != null && i < notes.size() && notes.get(i) != null
                    && !notes.get(i).trim().isEmpty()) ? notes.get(i).trim() : null;
            ingredients.add(new RecipeIngredient(recipeId, ingredientName, quantity, unit, note));
        }
        return ingredients;
    }

    //mengambil data akun 
    private Account currentAccount(Principal principal) {
        return accountRepository.findByUsername(principal.getName());
    }

    //melihat apakah akun tersebut memiliki resep
    private boolean ownsRecipe(Recipe recipe, Account account) {
        return recipe != null && account != null && recipe.getAccountId().equals(account.getId());
    }

    // User Route
    @GetMapping("/user/home")
    @PreAuthorize("hasRole('USER')")
    public String showAllRecipes(@RequestParam(defaultValue = "") String keyword,
            @RequestParam(name = "categoryIds", required = false) List<Integer> categoryIds, 
            @RequestParam(defaultValue = "true") boolean ascending,
            @RequestParam(defaultValue = "1") int page,
            Principal principal, Model model) {
        assignRecipeData(model, keyword, categoryIds, ascending, page, null);
        return "pages/user/home";
    }

    //ke html recipes
    @GetMapping("/user/recipes")
    @PreAuthorize("hasRole('USER')")
    public String showMyRecipes(@RequestParam(defaultValue = "") String keyword,
            @RequestParam(name = "categoryIds", required = false) List<Integer> categoryIds, 
            @RequestParam(defaultValue = "true") boolean ascending,
            @RequestParam(defaultValue = "1") int page,
            Principal principal, Model model) {
        Integer accountId = currentAccount(principal).getId();
        assignRecipeData(model, keyword, categoryIds, ascending, page, accountId);
        return "pages/user/recipes";
    }


    //buat nampilin detail resep
    @GetMapping("/user/recipes/{recipeId}")
    @PreAuthorize("hasRole('USER')")
    public String showRecipe(@PathVariable Integer recipeId, Principal principal, Model model) {
        Recipe recipe = recipeRepository.findById(recipeId);
        if (recipe == null) {
            return "redirect:/user/recipes";
        }
        model.addAttribute("recipe", recipe);
        model.addAttribute("canEditRecipe", principal != null && ownsRecipe(recipe, currentAccount(principal)));
        return "pages/user/recipe-view";
    }


    //menambahkan resep baru
    @GetMapping("/user/recipes/new")
    @PreAuthorize("hasRole('USER')")
    public String newRecipe(Model model) {
        addRecipeFormData(model, new Recipe(), List.of(), false, null);
        return "pages/user/recipe-add-edit";
    }


    //menyimpan resep
    @PostMapping("/user/recipes")
    @PreAuthorize("hasRole('USER')")
    public String createRecipe(@Valid @ModelAttribute("recipe") Recipe recipe,
            BindingResult bindingResult,
            @RequestParam(name = "categoryIds", required = false) List<Integer> categoryIds,
            @RequestParam(name = "ingredientNames", required = false) List<String> ingredientNames,
            @RequestParam(name = "quantities", required = false) List<BigDecimal> quantities,
            @RequestParam(name = "units", required = false) List<String> units,
            @RequestParam(name = "notes", required = false) List<String> notes,
            @RequestParam(name = "pictureFile", required = false) MultipartFile pictureFile,
            Principal principal, Model model) {
        Account account = currentAccount(principal);
        recipe.setAccountId(account.getId());
        recipe.setCategories(toCategories(categoryIds));
        recipe.setIngredients(toIngredients(recipe.getId(), ingredientNames, quantities, units, notes));
        try {
            if (pictureFile != null && !pictureFile.isEmpty()) {
                recipe.setPicture(pictureFile.getBytes());
            }
        } catch (IOException e) {
            addRecipeFormData(model, recipe, categoryIds, false, "Could not read the uploaded photo.");
            return "pages/user/recipe-add-edit";
        }
        if (bindingResult.hasErrors()) {
            addRecipeFormData(model, recipe, categoryIds, false, null);
            return "pages/user/recipe-add-edit";
        }
        recipeRepository.insert(recipe);
        return "redirect:/user/recipes/" + recipe.getId();
    }


    //menampilkan form edit resep
    @GetMapping("/user/recipes/{recipeId}/edit")
    @PreAuthorize("hasRole('USER')")
    public String editRecipe(@PathVariable Integer recipeId, Principal principal, Model model) {
        Recipe recipe = recipeRepository.findById(recipeId);
        Account account = currentAccount(principal);
        if (!ownsRecipe(recipe, account)) {
            throw new AccessDeniedException("You can only edit your own recipes");
        }
        List<Integer> categoryIds = recipe.getCategories().stream().map(Category::getId).toList();
        addRecipeFormData(model, recipe, categoryIds, true, null);
        return "pages/user/recipe-add-edit";
    }


    //update resep milik pengguna
    @PostMapping("/user/recipes/{recipeId}")
    @PreAuthorize("hasRole('USER')")
    public String updateRecipe(@PathVariable Integer recipeId,
            @Valid @ModelAttribute("recipe") Recipe recipe,
            BindingResult bindingResult,
            @RequestParam(name = "categoryIds", required = false) List<Integer> categoryIds,
            @RequestParam(name = "ingredientNames", required = false) List<String> ingredientNames,
            @RequestParam(name = "quantities", required = false) List<BigDecimal> quantities,
            @RequestParam(name = "units", required = false) List<String> units,
            @RequestParam(name = "notes", required = false) List<String> notes,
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
        recipe.setIngredients(toIngredients(recipeId, ingredientNames, quantities, units, notes));
        //pake foto lama kalo user ga ngasih foto
        if (pictureFile == null || pictureFile.isEmpty()) {
            recipe.setPicture(existing.getPicture());
        } else {
            try {
                recipe.setPicture(pictureFile.getBytes());
            } catch (IOException e) {
                addRecipeFormData(model, recipe, categoryIds, true, "Could not read the uploaded photo.");
                return "pages/user/recipe-add-edit";
            }
        }
        if (bindingResult.hasErrors()) {
            addRecipeFormData(model, recipe, categoryIds, true, null);
            return "pages/user/recipe-add-edit";
        }
        recipeRepository.update(recipe);
        return "redirect:/user/recipes/" + recipeId;
    }


    //hapus resep 
    @PostMapping("/user/recipes/{recipeId}/delete")
    @PreAuthorize("hasRole('USER')")
    public String deleteRecipe(@PathVariable Integer recipeId, Principal principal) {
        Recipe recipe = recipeRepository.findById(recipeId);
        if (!ownsRecipe(recipe, currentAccount(principal))) {
            throw new AccessDeniedException("You can only delete your own recipes");
        }
        recipeRepository.deleteById(recipeId);
        return "redirect:/user/recipes";
    }
}
