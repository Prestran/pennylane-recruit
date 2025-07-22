module Recipes
  class Searcher
    attr_accessor :ingredients, :params

    def initialize(params)
      @params = params
    end

    def call
      Recipe.page(params[:page])
    end


    private
    def ingredients
      @ingredients ||= params.dig(:q, :ingredients)
    end
  end
end
