# WeatherApp

Basic `MVVM-C` weather application built with `UIKit`.

## Features

- Search weather by city name
- Show current weather
- Show forecast data
- Navigate from home screen to detail screen with `Coordinator`

## Architecture

- `MVVM-C`
- `UIKit`
- `URLSession`
- `Codable`

## Project Structure

- `App`: app lifecycle and app config
- `Coordinator`: navigation flow
- `Core/Network`: endpoint, network manager, errors
- `Models`: API response models
- `Modules`: home and detail screens with view models
- `Services`: weather service layer

## API Key Setup

Create `WeatherApp/Secrets.xcconfig` and add:

```xcconfig
OPEN_WEATHER_API_KEY = YOUR_API_KEY_HERE
```

The project already includes `WeatherApp/Secrets.example.xcconfig` as a template.

## Notes

- `WeatherApp/Secrets.xcconfig` is ignored by git and should not be committed.
- The app reads the API key from `Info.plist` at runtime.
