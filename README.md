# Weather API - Ruby on Rails Application

A simple Ruby on Rails weather app that fetches weather data for any location.
Built for the Apple coding assignment with caching and clean architecture.

## 🌦 Features
- Enter any city, address, or ZIP code to get current weather
- Shows temperature, high/low, and weather conditions
- Smart caching for 30 minutes to improve performance

## 🛠 Setup Instructions

**Ruby version:** 2.6.0
**Rails version:** 5.2.8+

### Quick Start
```bash
bundle install
rails credentials:edit  #add api_key
rails server
```

### API Configuration
Add your OpenWeatherMap API key to Rails credentials:
```yaml
weather_api:
  key: #I have added the key( we will get this in openweathermap website after signup)
  base_url: https://api.openweathermap.org/data/2.5
```

## 🧪 Testing
Run the complete test suite with RSpec:
```bash
bundle exec rspec
```
Tests cover both unit tests and real API integration.

## 📡 API Usage
- **GET /** - Main search form
- **GET /weather?location=<location>** - Get weather data
- Supports cities, addresses, and ZIP codes

## 🗄 Caching Strategy
Weather data is cached for 30 minutes per ZIP code.
Cache status is shown to users (⚡ for cached, 🔄 for fresh data).

## 🏗 Architecture
- **WeatherController**: Handles web requests and user input
- **WeatherService**: Contains business logic for API calls and caching  
- **Service Object Pattern**: Clean separation of concerns for maintainability

## 🔧 Key Components
- **Geocoding**: Converts any location format to coordinates
- **External API**: OpenWeatherMap integration with error handling
- **Intelligent Caching**: ZIP code based caching with 30-minute expiration

## 📈 Enterprise Features
- Comprehensive error handling and user-friendly messages
- Detailed logging for monitoring and debugging
- Input validation and security best practices
- Full test coverage with RSpec

## 🚀 Production Ready
- Environment-specific configuration management
- Encrypted credentials for API keys
- Redis-ready caching for production scaling
