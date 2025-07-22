class RecipesController < ApplicationController
  before_action :recipes
  def index; end

  private

  def recipes
    @recipes ||= Recipes::Searcher.new(params).call
  end

end
