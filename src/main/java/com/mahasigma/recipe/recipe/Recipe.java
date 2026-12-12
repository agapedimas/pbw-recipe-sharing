package com.mahasigma.recipe.recipe;

import java.util.Base64;
import java.util.List;

import com.mahasigma.recipe.account.Account;
import com.mahasigma.recipe.category.Category;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Recipe {
    private Integer id;
    private Integer accountId;
    private Account account;

    @NotBlank(message = "Title is required")
    @Size(max = 255, message = "Title must be at most 255 characters")
    private String title;

    private byte[] picture;

    @Size(max = 100, message = "Description must be at most 100 characters")
    private String description;

    @NotBlank(message = "Instructions are required")
    private String instructions;

    private List<Category> categories;
    private List<RecipeIngredient> ingredients;

    public String getPictureBase64() {
        return picture == null || picture.length == 0
                ? null
                : Base64.getEncoder().encodeToString(picture);
    }
}
