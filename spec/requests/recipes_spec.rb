require 'rails_helper'

RSpec.describe "Recipes", type: :request do
  let(:params) { { q: { ingredients: "salt, flour, apples" } } }

  describe "GET /index" do
    it "returns http success" do
      get :index, params: params

      expect(response).to have_http_status(:ok)
    end
  end
end
