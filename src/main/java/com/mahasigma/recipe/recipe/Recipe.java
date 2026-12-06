package com.mahasigma.recipe.recipe;

import com.mahasigma.recipe.category.Category;
import java.util.List;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;



@Data 
@AllArgsConstructor 
@NoArgsConstructor 
public class Recipe {
    private int id;
    private String judul;

    //maksimal deskripsi adalah 100 kata 
    @Size (max = 100)
    private String deskripsi ; 
    private String [] instruksi;
    private List<Category> kategori;
}
