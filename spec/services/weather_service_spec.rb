require "rails_helper"

RSpec.describe "Weather API Integration", type: :integration do
  let(:service) { WeatherService.new }

  context "with a valid city" do
    let(:city) { "Hyderabad" }

    it "returns weather details" do
      result = service.fetch_weather(city)

      expect(result).to include(:temp, :description)
      expect(result[:temp]).to be_a(Numeric)
      expect(result[:description]).to be_a(String)
    end
  end

  context "with an invalid city" do
    let(:city) { "InvalidCityName123" }

    it "returns an error message" do
      result = service.fetch_weather(city)
      expect(result).to include(:error)
      expect(result[:error]).to eq("Location not found")
    end
  end
end
