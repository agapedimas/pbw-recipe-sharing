package com.mahasigma.recipe.category;

import java.util.List;
import java.util.Map;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.mahasigma.recipe.recipe.RecipeRepository;

import jakarta.validation.Valid;

@Controller
public class CategoryController {
    private final CategoryRepository categoryRepository;
    private final RecipeRepository recipeRepository;

    public CategoryController(
        CategoryRepository categoryRepository, 
        RecipeRepository recipeRepository
    ) {
        this.categoryRepository = categoryRepository;
        this.recipeRepository = recipeRepository;
    }

    private void assignCategoryData(
        Model model,
        String keyword,
        boolean ascending,
        int page
    ) {
        int pageSize = 5;
        int totalCategories = categoryRepository.countCategories(keyword);
        int totalPages = (int) Math.ceil((double) totalCategories / pageSize);

        if (totalPages < 1) {
            page = 1;
        } 
        else if (page < 1) {
            page = 1;
        } 
        else if (page > totalPages) {
            page = totalPages;
        }

        List<Category> categories = categoryRepository.findCategories(keyword, ascending, page, pageSize);
        List<Map<String, Object>> categoryStatistics = categoryRepository.getCategoryStatistics();

        model.addAttribute("categories", categories);
        model.addAttribute("keyword", keyword);
        model.addAttribute("ascending", ascending);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalCategories", totalCategories);
        model.addAttribute("categoryStatistics", categoryStatistics);
    }

    @GetMapping("/admin/categories")
    @PreAuthorize("hasRole('ADMIN')")
    public String showCategory(
        @RequestParam(defaultValue = "") String keyword,
        @RequestParam(defaultValue = "true") boolean ascending,
        @RequestParam(defaultValue = "1") int page,
        Model model
    ) {
        model.addAttribute("category", new Category());
        if (keyword == null)
            keyword = "";
        else
            keyword = keyword.trim().replaceAll("\\s+", " ");
        assignCategoryData(model, keyword, ascending, page);
        return "pages/admin/categories";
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

    @GetMapping("/admin/category/new")
    @PreAuthorize("hasRole('ADMIN')")
    public String newCategory(Model model) {
        model.addAttribute("category", new Category());
        model.addAttribute("editing", false);
        return "pages/admin/category-add-edit";
    }

    @GetMapping("/admin/categories/edit/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String editCategory(
        @PathVariable Integer id,
        Model model
    ) {
        Category category = categoryRepository.findById(id);
        if (category == null) {
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", category);
        model.addAttribute("editing", true);
        return "pages/admin/category-add-edit";
    }

    @PostMapping("/admin/categories")
    @PreAuthorize("hasRole('ADMIN')")
    public String createCategory(
        @Valid @ModelAttribute("category") Category category,
        BindingResult bindingResult,
        Model model
    ) {
        if (!bindingResult.hasErrors() && categoryRepository.existsByName(category.getName())) {
            bindingResult.rejectValue("name", "duplicate", "Category name already exists");
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("editing", false);
            return "pages/admin/category-add-edit";
        }

        categoryRepository.insert(category);

        return "redirect:/admin/categories";
    }

    @PostMapping("/admin/categories/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String updateCategory(
        @PathVariable Integer id,
        @Valid @ModelAttribute("category") Category category,
        BindingResult bindingResult,
        Model model
    ) {
        category.setId(id);
        if (!bindingResult.hasErrors()
                && categoryRepository.existsByNameExceptId(category.getName(), id)) {
            bindingResult.rejectValue("name", "duplicate", "Category name already exists");
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("editing", true);
            return "pages/admin/category-add-edit";
        }

        categoryRepository.update(category);
        return "redirect:/admin/categories";
    }

    @PostMapping("/admin/categories/delete/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String deleteCategory(@PathVariable Integer id) {
        categoryRepository.deleteById(id);
        return "redirect:/admin/categories";
    }
}
