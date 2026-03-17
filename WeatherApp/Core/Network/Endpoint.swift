//
//  Endpoint.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation

enum Endpoint {
    case currentWeather(city: String)
    case forecast(city: String)

    private var baseURL: String {
        "https://api.openweathermap.org/data/2.5"
    }

    private var path: String {
        switch self {
        case .currentWeather:
            return "/weather"
        case .forecast:
            return "/forecast"
        }
    }

    private var queryItems: [URLQueryItem] {
        switch self {
        case .currentWeather(let city), .forecast(let city):
            return [
                URLQueryItem(name: "q", value: city),
                URLQueryItem(name: "appid", value: AppConfig.openWeatherAPIKey),
                URLQueryItem(name: "units", value: "metric")
            ]
        }
    }

    var urlRequest: URLRequest? {
        guard var components = URLComponents(string: baseURL + path) else {
            return nil
        }

        components.queryItems = queryItems

        guard let url = components.url else {
            return nil
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 30
        return request
    }
}
