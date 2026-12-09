package com.mahasigma.recipe.category;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.validation.Valid;

@Controller
public class CategoryController {
    private final CategoryRepository categoryRepository;

    public CategoryController(CategoryRepository categoryRepository) {
        this.categoryRepository = categoryRepository;
    }

    private void addCategoryData(Model model, String keyword, boolean ascending, int page) {
        int pageSize = 5;
        int totalCategories = categoryRepository.countCategories(keyword);
        int totalPages = (int) Math.ceil((double) totalCategories / pageSize);

        if (totalPages < 1) {
            page = 1;
        } else if (page < 1) {
            page = 1;
        } else if (page > totalPages) {
            page = totalPages;
        }

        model.addAttribute(
                "categories",
                categoryRepository.findCategories(
                        keyword, ascending, page, pageSize));

        model.addAttribute("keyword", keyword);
        model.addAttribute("ascending", ascending);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalCategories", totalCategories);
        model.addAttribute(
            "categoryStatistics",
            categoryRepository.getCategoryStatistics()
        );
    }

    @GetMapping("/admin/categories")
    @PreAuthorize("hasRole('ADMIN')")
    public String showCategory(@RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "true") boolean ascending,
            @RequestParam(defaultValue = "1") int page,
            Model model) {

        model.addAttribute("category", new Category());

        addCategoryData(model, keyword, ascending, page);

        return "pages/admin/categoryManagement";
    }

    @PostMapping("/admin/categories")
    @PreAuthorize("hasRole('ADMIN')")
    public String createCategory(@Valid @ModelAttribute("category") Category category,
                                 BindingResult bindingResult,
                                 Model model) {

        if (!bindingResult.hasErrors() && categoryRepository.existsByName(category.getName())) {
            bindingResult.rejectValue("name", "duplicate", "Category name already exists");
        }

        if (bindingResult.hasErrors()) {
            addCategoryData(model, "", true, 1);
            return "pages/admin/categoryManagement";
        }

        categoryRepository.insert(category);

        return "redirect:/admin/categories";
    }

    @PostMapping("/admin/categories/delete/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String deleteCategory(@PathVariable Integer id) {
        categoryRepository.deleteById(id);
        return "redirect:/admin/categories";
    }
}
