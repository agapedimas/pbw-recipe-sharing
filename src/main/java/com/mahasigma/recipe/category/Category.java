package com.mahasigma.recipe.category;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Category {
    private Integer id;

    @NotBlank(message = "Name is required")
    @Size(min = 4, max = 255, message = "Name must be between 4 and 255 characters")
    private String name;

    private String description;
    
    public void setName(String name) {
        this.name = name == null ? null : name.trim();
}

}