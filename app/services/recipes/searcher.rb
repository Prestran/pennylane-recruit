module Recipes
  class Searcher
    attr_accessor :ingredients

    def initialize(ingredients)
      @ingredients = ingredients
    end

    def call
      Recipe.all
    end
  end
end
