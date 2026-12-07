package com.mahasigma.recipe.category;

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

    @GetMapping("/category")
    public String showCategory( @RequestParam(defaultValue = "") String keyword, 
                                @RequestParam(defaultValue = "true") boolean ascending, 
                                Model model) {

        model.addAttribute(
            "categories", 
            categoryRepository.findCategories(keyword, ascending, 1, 5)
        );
        
        model.addAttribute("category", new Category());
        model.addAttribute("keyword", keyword);
        model.addAttribute("ascending", ascending);

        return "pages/admin/categoryManagement";
    }

    @PostMapping("/category")
    public String createCategory(@Valid @ModelAttribute("category") Category category, BindingResult bindingResult, Model model) {

        if (!bindingResult.hasErrors() && categoryRepository.existsByName(category.getName())) {
            bindingResult.rejectValue("name", "duplicate", "Category name already exists");
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("categories",categoryRepository.findAll());
            return "pages/admin/categoryManagement";
        }
        
        categoryRepository.insert(category);
        
        return "redirect:/category";
    }

    @PostMapping("/category/delete/{id}")
    public String deleteCategory(@PathVariable Integer id) {
        categoryRepository.deleteById(id);

        return "redirect:/category";
    }
}  
