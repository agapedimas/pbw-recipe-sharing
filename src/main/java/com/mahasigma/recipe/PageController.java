package com.mahasigma.recipe;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {
    @GetMapping("/")
    public String landingPage() {
        return "pages/landing/home";
    }

    @GetMapping("/about")
    public String aboutPage() {
        return "pages/landing/about";
    }
}
