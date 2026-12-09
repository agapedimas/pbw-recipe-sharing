package com.mahasigma.recipe;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PageController {

    @GetMapping({ "", "/home" })
    public String homePage() {
        return "pages/default/home";
    }

    @GetMapping("/about")
    public String aboutPage() {
        return "pages/default/about";
    }

    @GetMapping("/search")
    public String searchPage(@RequestParam String query, Model model) {
        model.addAttribute("query", query);
        return "pages/default/search";
    }
}
