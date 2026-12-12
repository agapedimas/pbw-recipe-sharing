package com.mahasigma.recipe.category;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import com.mahasigma.recipe.recipe.RecipeRepository;

@Controller
public class CategoryPageController {
    private final CategoryRepository categoryRepository;
    private final RecipeRepository recipeRepository;

    public CategoryPageController(CategoryRepository categoryRepository, RecipeRepository recipeRepository) {
        this.categoryRepository = categoryRepository;
        this.recipeRepository = recipeRepository;
    }

    @GetMapping("/user/recipes/category/{categoryName}")
    @PreAuthorize("hasRole('USER')")
    public String showCategory(
            @PathVariable String categoryName,
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "true") boolean ascending,
            @RequestParam(defaultValue = "1") int page, 
            Model model
        ) {
        Category category = categoryRepository.findByName(categoryName);
        if (category == null) {
            return "redirect:/recipes";
        }
        int pageSize = 16;
        int totalRecipes = recipeRepository.count(keyword, category.getId());
        int totalPages = (int) Math.ceil((double) totalRecipes / pageSize);
        page = totalPages == 0 ? 1 : Math.max(1, Math.min(page, totalPages));
        model.addAttribute("category", category);

        model.addAttribute("keyword", keyword);
        model.addAttribute("ascending", ascending);
        model.addAttribute("recipes", recipeRepository.findRecipes(keyword, category.getId(), ascending, page, pageSize));
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalRecipes", totalRecipes);

        return "pages/user/category";
    }
}
