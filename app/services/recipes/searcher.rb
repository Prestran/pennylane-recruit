module Recipe
  class Searcher
    def initialize(ingredients)
      @ingredients = ingredients
    end

    def call
      true
    end
  end
end