package com.mahasigma.recipe;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;


@Controller
public class PageController {
    @GetMapping("/signin")
    public String signInPage() {
        return "pages/signin";
    }

    @GetMapping("")
    public String homePage() {
        return "pages/user/home";
    }
    
    @GetMapping("/recipes")
    public String recipesPage() {
        return "pages/user/recipes";
    }
    
    @GetMapping("/recipes/{recipeId}")
    public String recipeViewPage(
        @PathVariable("recipeId") Long recipeId, 
        Model model
    ) {
        // Recipe recipe = recipeService.findById(recipeId);
        // model.addAttribute("recipe", recipe);
        
        return "pages/user/recipe-view";
    }

    
    @GetMapping("/about")
    public String aboutPage() {
        return "pages/user/about";
    }
    
    @GetMapping("/search")
    public String searchPage(
        @RequestParam String query, 
        Model model
    ) {
        model.addAttribute("query", query);

        return "pages/user/search";
    }
}
