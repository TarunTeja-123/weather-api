class WeatherController < ApplicationController
  def index
  end

  def show
    location = params[:location]
    service = WeatherService.new
    @weather = service.fetch_weather(location)
    @searched_location = location
  end
end
