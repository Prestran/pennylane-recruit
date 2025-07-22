class AddIndexToIngredientsRecipes < ActiveRecord::Migration[8.0]
  def change
    add_index :recipes, :ingredients, using: :gin
  end
end
