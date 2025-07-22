module Recipes
  class Searcher
    attr_accessor :ingredients, :params

    def initialize(params)
      @params = params
    end

    def call
      return Recipe.page(params[:page]) if ingredients.nil? || ingredients.empty?

      Kaminari.paginate_array(Recipe.find_by_sql(recipes_query)).page(params[:page]).per(10)
    end


    private
    def ingredients
      @ingredients ||= params.dig(:q, :ingredients)
    end

    def recipes_query
      sql = <<-SQL
        SELECT
            *,
            ts_rank(
                to_tsvector('english', array_to_string(ingredients, ',')),
                to_tsquery('english', :search_ingredients)
            ) AS rank
        FROM recipes
        WHERE
            to_tsvector('english', array_to_string(ingredients, ',')) @@
            to_tsquery('english', :search_ingredients)
        ORDER BY rank DESC
      SQL
      Recipe.sanitize_sql([sql, {
        search_ingredients: ingredients_searchable,
        }
      ])
    end

    def ingredients_searchable
      ingredients.split(',').map(&:split).flatten.join("&")
    end
  end
end
