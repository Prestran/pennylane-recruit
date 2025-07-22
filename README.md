# README

### Application that allows user to search a database of over 10000 recipes by providing a list of ingredients.

### 

## SETUP
1. Set ENV variables for database:

`INGREDIENTS_APP_DATABASE_USERNAME`
`INGREDIENTS_APP_DATABASE_PASSWORD`
`INGREDIENTS_APP_DATABASE_PORT`
`INGREDIENTS_APP_DATABASE_HOST`

by writing for example `export PENNYLANE_RECRUIT_DATABASE_PORT="5433" ` or by editing .bashrc.

2. Provide records for database by executing `rails console`
    - `Recipes::Populator.new.call`
Or run rake task
    - `rake recipes:create_recipes`
3. Run `bin/setup`
4. App is available on the `localhost:3000` address