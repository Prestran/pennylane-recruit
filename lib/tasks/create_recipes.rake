namespace :recipes do
  desc "Creates Recipes in database"
  task create_recipes: :environment do
    Recipes::Creator.new.call
  end
end