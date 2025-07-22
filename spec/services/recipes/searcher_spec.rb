require 'rails_helper'

RSpec.describe Recipes::Searcher do
  let(:recipe_one) { Recipe.create(title: "The one", ingredients: %w[salt flour]) }
  let(:params) { { ingredients: "salt, flour" } }


  before do
    Recipe.create(title: "Distraction0", ingredients: %w[salt tomato])
    Recipe.create(title: "Distraction1", ingredients: %w[flour cucumber])
    Recipe.create(title: "Distraction2", ingredients: %w[bread butter])
  end

  describe "#call" do
    it "returns correct recipe" do
      expect(described_class.new(params).call).to eq recipe_one
    end

    it "returns correct number of recipes found" do
      expect(described_class.new("salt").count).to eq 2
    end

    it "returns blank array when found none recipes" do
      expect(described_class.new("salmon").call).to eq []
    end
  end
end