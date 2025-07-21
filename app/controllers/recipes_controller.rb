class RecipesController < ApplicationController
  before_action :recipes
  def index; end

  private

  def recipes
    @recipes ||= Recipe::Searcher.new(ingredients).call
  end

  def ingredients
    @ingredients ||= params.dig(:q, :ingredients)
  end
end
