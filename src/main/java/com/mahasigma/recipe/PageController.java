package com.mahasigma.recipe;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PageController {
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

    @GetMapping("")
    public String homePage() {
        return "pages/user/home";
    }

    @GetMapping("/about")
    public String aboutPage() {
        return "pages/user/about";
    }

    @GetMapping("/search")
    public String searchPage(@RequestParam String query, Model model) {
        model.addAttribute("query", query);
        return "pages/user/search";
    }
}
