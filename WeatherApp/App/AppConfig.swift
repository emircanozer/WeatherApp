//
//  AppConfig.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation

enum AppConfig {
    static var openWeatherAPIKey: String {
        guard let apiKey = Bundle.main.object(forInfoDictionaryKey: "OPEN_WEATHER_API_KEY") as? String,
              !apiKey.isEmpty,
              apiKey != "$(OPEN_WEATHER_API_KEY)" else {
            fatalError("OPEN_WEATHER_API_KEY is missing. Check Secrets.xcconfig.")
        }

        return apiKey
    }
}
