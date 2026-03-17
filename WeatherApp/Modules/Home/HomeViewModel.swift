//
//  Home.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation

@MainActor
final class HomeViewModel {
    private let weatherService: WeatherServiceProtocol

    var currentWeather: CurrentWeatherResponse?
    var forecast: ForecastResponse?
    var isLoading = false
    var errorMessage: String?
    var onStateChange: (() -> Void)?

    init(weatherService: WeatherServiceProtocol = WeatherService()) {
        self.weatherService = weatherService
    }

    func fetchWeather(for city: String) async {
        let trimmedCity = city.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedCity.isEmpty else {
            errorMessage = "Please enter a city name."
            currentWeather = nil
            forecast = nil
            onStateChange?()
            return
        }

        isLoading = true
        errorMessage = nil
        onStateChange?()

        do {
            async let currentWeatherRequest = weatherService.fetchCurrentWeather(for: trimmedCity)
            async let forecastRequest = weatherService.fetchForecast(for: trimmedCity)

            currentWeather = try await currentWeatherRequest
            forecast = try await forecastRequest
        } catch NetworkError.cityNotFound {
            currentWeather = nil
            forecast = nil
            errorMessage = "City not found."
        } catch {
            currentWeather = nil
            forecast = nil
            errorMessage = "Something went wrong. Please try again."
        }

        isLoading = false
        onStateChange?()
    }
}
