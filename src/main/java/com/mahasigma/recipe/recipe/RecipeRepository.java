package com.mahasigma.recipe.recipe;

import com.mahasigma.recipe.category.Category;
import com.mahasigma.recipe.category.CategoryRepository;

import java.sql.Array;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository 
public  class RecipeRepository {
    private final JdbcTemplate jdbcTemplate;
    private final CategoryRepository categoryRepository;

    public RecipeRepository(JdbcTemplate jdbcTemplate , CategoryRepository categoryRepository){
        this.jdbcTemplate = jdbcTemplate;
        this.categoryRepository = categoryRepository;
    }

    private Recipe mapRowToRecipe(ResultSet rs , int rowNum) throws SQLException{
        Array sqlArray = rs.getArray("instruksi");

        String [] instruksi;    
        if (sqlArray != null) {
            instruksi = (String[]) sqlArray.getArray();
        }
        else{
            instruksi = new String[0];
        }

        Recipe recipe = new Recipe();
        recipe.setId(rs.getInt("id"));
        recipe.setJudul(rs.getString("judul"));
        recipe.setDeskripsi(rs.getString("deskripsi"));
        recipe.setInstruksi(instruksi);
        recipe.setGambar(rs.getBytes("gambar"));

        return  recipe;
    
    }

    private List<Category> findCategoriesByRecipeId(Integer recipeId) {
        String sql = "SELECT category.id, category.name, category.description\n" +
                     "FROM category\n" +
                     "JOIN recipe_category rc ON rc.category_id = category.id\n" +
                     "WHERE rc.recipe_id = ?\n" +
                     "ORDER BY category.name ASC";

        List<Category> list = jdbcTemplate.query(sql, categoryRepository::mapRowToCategory, recipeId);
        return list;
    }

    private void insertRecipeCategories(Integer recipeId, List<Category> categories){
        if (categories == null || categories.isEmpty()){
            return ;
        }

        String sql  = "INSERT INTO recipe_category (recipe_id , category_id) VALUES (?,?)";
        for(Category category :categories){
            jdbcTemplate.update(sql,recipeId,category.getId());
        }
    }

    public List <Recipe> findAll(){
        String sql = "SELECT id, judul, deskripsi, instruksi, gambar \n" +
                     "FROM recipe \n" +
                     "ORDER BY id DESC";
        //mengambil semua data resep
        List<Recipe> recipes = jdbcTemplate.query(sql, this::mapRowToRecipe);

        //mengisi kategori dari data resep tersebut
        for (Recipe recipe : recipes) {
        recipe.setKategori(findCategoriesByRecipeId(recipe.getId()));

        }
        return  recipes;
    }

    public Recipe findById(Integer id){
        String sql = "SELECT id, judul, deskripsi, instruksi, gambar \n" +
                     "FROM  recipe \n"+
                     "WHERE id = ?";

        //mengambil resep dengan id tersebut
        //menggunakan list karent jdbc selalu mengembalikan list
        List<Recipe> recipes = jdbcTemplate.query(sql, this::mapRowToRecipe,id);
        if (recipes.isEmpty()) {
            return null;
        }

        //mengisi kategori dari resep tersebut
        Recipe recipe = recipes.get(0);
        recipe.setKategori(findCategoriesByRecipeId(recipe.getId()));
        return recipe;
    }

    //mengembalikan int bukan boolean karena template jdbc standarnya int
    public int insert(Recipe recipe) {
        String sql = "INSERT INTO recipe (judul, deskripsi, instruksi, gambar)\n" +
                     "VALUES (?, ?, ?, ?)\n" +
                     "RETURNING id";


        //mengembalikan id dari query sql
        Integer newRecipeId = jdbcTemplate.queryForObject(
            sql,
            Integer.class,
            recipe.getJudul(),
            recipe.getDeskripsi(),
            recipe.getInstruksi(),
            recipe.getGambar()
        );

        //kalau berhasil
        if (newRecipeId != null) {
            recipe.setId(newRecipeId);
            insertRecipeCategories(newRecipeId, recipe.getKategori());
            return 1;
        }

        return 0;
    }

    public int update (Recipe recipe ){
        String sql = "UPDATE recipe \n"+
                     "SET judul = ?, deskripsi = ?, instruksi = ?, gambar = ? \n"+
                     "WHERE id = ?";
        
        //mengembalikan berapa row yang terganti
        int affected = jdbcTemplate.update(sql,
                        recipe.getJudul(),
                        recipe.getDeskripsi(),
                        recipe.getInstruksi(),
                        recipe.getGambar(),
                        recipe.getId());
        
        //menghapus seluruh kategori yang menempel dengan id resep tersebut
        jdbcTemplate.update("DELETE FROM recipe_category WHERE recipe_id = ?",recipe.getId());
        //menambahkan kategori baru di resep tersebut
        insertRecipeCategories(recipe.getId(), recipe.getKategori());

        return affected;
    }

    public int deleteById(Integer id) {
        //menghapus di tabel recipe_category terlebih dahulu
        jdbcTemplate.update("DELETE FROM recipe_category WHERE recipe_id = ?", id);

        String sql = "DELETE FROM recipe\n" +
                     "WHERE id = ?";
        //baru hapus di tabel resep
        int status = jdbcTemplate.update(sql, id);

        //return 1 berhasil , 0 gagal/tidak ada perubahan
        return status;
    }

    public List<Recipe> searchByJudul(String keyword) {
        String sql = "SELECT id, judul, deskripsi, instruksi, gambar \n" +
                     "FROM recipe \n" +
                     "WHERE LOWER(judul) LIKE LOWER(?) \n" +
                     "ORDER BY judul ASC";

        //mengembalikan seluruh resep yang memiliki keyword tersebut
        List<Recipe> recipes = jdbcTemplate.query(sql, this::mapRowToRecipe, "%" + keyword + "%");


        //memasukan kategori di resep resep tersebut
        for (Recipe recipe : recipes) {
            recipe.setKategori(findCategoriesByRecipeId(recipe.getId()));
        }

        return recipes;
    }

    //method mengembalikan ada berapa resep total
    public int count() {
        String sql = "SELECT COUNT(*) FROM recipe";
        Integer total = jdbcTemplate.queryForObject(sql, Integer.class);
        if (total != null) {
            return total;
        }
        return 0;
    }


}