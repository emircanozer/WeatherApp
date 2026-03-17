//
//  WeatherServices.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation

protocol WeatherServiceProtocol {
    func fetchCurrentWeather(for city: String) async throws -> CurrentWeatherResponse
    func fetchForecast(for city: String) async throws -> ForecastResponse
}

final class WeatherService: WeatherServiceProtocol {
    private let networkManager: NetworkManaging

    init(networkManager: NetworkManaging = NetworkManager()) {
        self.networkManager = networkManager
    }

    func fetchCurrentWeather(for city: String) async throws -> CurrentWeatherResponse {
        try await networkManager.fetch(
            CurrentWeatherResponse.self,
            from: .currentWeather(city: city)
        )
    }

    func fetchForecast(for city: String) async throws -> ForecastResponse {
        try await networkManager.fetch(
            ForecastResponse.self,
            from: .forecast(city: city)
        )
    }
}
