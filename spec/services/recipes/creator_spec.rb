require 'rails_helper'

RSpec.describe Recipes::Creator do
  let(:path) { Rails.root.join("spec", "fixtures", "recipes-en.json") }

  describe "#call" do
    it "creates correct number of Recipes" do
      expect { described_class.new(path).call  }.to change { Recipe.count }.by(10013)
    end
  end
end