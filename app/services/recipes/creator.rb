module Recipes
  class Creator
    FILE_PATH = "spec/fixtures/recipes-en.json"

    attr_accessor :file_path
    def initialize(file_path: nil)
      @file_path = file_path || FILE_PATH
    end

    def call
      Recipe.insert_all(parsed_recipes)
    end

    private

    def recipes_file
      File.read(file_path)
    end

    def parsed_recipes
      JSON.parse(recipes_file)
    end
  end
end