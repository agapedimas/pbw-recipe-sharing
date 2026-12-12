package com.mahasigma.recipe.recipe;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class RecipeIngredient {
    private Integer recipeId;
    private String name;
    private BigDecimal quantity;
    private String unit;
    private String notes;
}
