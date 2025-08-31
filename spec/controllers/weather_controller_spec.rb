# spec/controllers/weather_controller_spec.rb
require 'rails_helper'

RSpec.describe WeatherController, type: :controller do
  describe "GET #show (real API call)" do
    context "when a real valid location is given" do
      let(:location) { "Chennai" }

      before do
        get :show, params: { location: location }
      end

      it "returns success" do
        expect(response).to have_http_status(:ok)
      end

      it "assigns real weather data from service" do
        weather = assigns(:weather)

        expect(weather).not_to be_nil
        expect(weather).to be_a(Hash) 
        expect(assigns(:searched_location)).to eq(location)
      end
    end

    context "when no location is provided" do
      before { get :show }

      it "returns success with error" do
        expect(response).to have_http_status(:ok)
        expect(assigns(:weather)[:error]).to eq("Missing location")
        expect(assigns(:searched_location)).to be_nil
      end
    end
  end
end
