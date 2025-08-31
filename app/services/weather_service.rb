class WeatherService
    include HTTParty
    base_uri Rails.application.credentials.dig(:weather_api, :base_url)
  
    def initialize
      @api_key = Rails.application.credentials.dig(:weather_api, :key)
    end
  
    def fetch_weather(location)
      return { error: "Missing location" } if location.blank?

      # 1. Geocode input (city, address, or zip)
      result = Geocoder.search(location).first
      return { error: "Location not found" } unless result
  
      lat, lon = result.latitude, result.longitude
      zip_code = result.postal_code || location.to_s.strip   # for to test  the location take the "Mount Everest" as example
 
      # 2. Cache key (prefer postal_code if available)
      cache_key = "weather_#{zip_code}"

      cached_value = Rails.cache.read(cache_key)

      return cached_value.merge(cached: true) if cached_value
        
      # 3. Call OpenWeather with lat/lon
      response = self.class.get("/weather", query: {
        lat: lat,
        lon: lon,
        appid: @api_key,
        units: "metric"
      })
  
      return { error: "Weather API error: #{response.parsed_response}" } unless response.success?
  
      payload = {
        temp: response["main"]["temp"],
        high: response["main"]["temp_max"],
        low: response["main"]["temp_min"],
        description: response["weather"].first["description"],
        zip: zip_code,
        location: result.address,
        cached: false
      }
  
      # 4. Save in cache for 30 minutes
      Rails.cache.write(cache_key, payload, expires_in: 30.minutes)
      payload
    rescue => e
      { error: "Unexpected error: #{e.message}", cached: false }
    end
  end
  