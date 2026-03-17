//
//  DetailViewModel.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation

final class DetailViewModel {
    let currentWeather: CurrentWeatherResponse
    let forecast: ForecastResponse

    init(currentWeather: CurrentWeatherResponse, forecast: ForecastResponse) {
        self.currentWeather = currentWeather
        self.forecast = forecast
    }

    var navigationTitle: String {
        currentWeather.name
    }

    var currentWeatherText: String {
        let description = currentWeather.weather.first?.description ?? "-"

        return """
        City: \(currentWeather.name), \(currentWeather.sys.country)
        Temperature: \(currentWeather.main.temp)°C
        Feels Like: \(currentWeather.main.feelsLike)°C
        Humidity: \(currentWeather.main.humidity)%
        Wind Speed: \(currentWeather.wind.speed) m/s
        Description: \(description)
        """
    }

    var forecastText: String {
        guard !forecast.list.isEmpty else {
            return "No forecast data available."
        }

        return forecast.list.prefix(8).map { item in
            let description = item.weather.first?.description ?? "-"
            return """
            \(item.dateText)
            Temp: \(item.main.temp)°C
            Feels Like: \(item.main.feelsLike)°C
            Humidity: \(item.main.humidity)%
            Wind: \(item.wind.speed) m/s
            Description: \(description)
            """
        }.joined(separator: "\n\n")
    }
}
