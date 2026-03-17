//
//  WeatherModel.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation

struct CurrentWeatherResponse: Codable {
    let name: String
    let main: MainInfo
    let weather: [WeatherInfo]
    let wind: WindInfo
    let sys: SystemInfo

    struct MainInfo: Codable {
        let temp: Double
        let feelsLike: Double
        let humidity: Int

        enum CodingKeys: String, CodingKey {
            case temp
            case feelsLike = "feels_like"
            case humidity
        }
    }

    struct WeatherInfo: Codable {
        let main: String
        let description: String
        let icon: String
    }

    struct WindInfo: Codable {
        let speed: Double
    }

    struct SystemInfo: Codable {
        let country: String
    }
}

struct ForecastResponse: Codable {
    let list: [ForecastItem]
    let city: ForecastCity

    struct ForecastItem: Codable {
        let dateText: String
        let main: MainInfo
        let weather: [WeatherInfo]
        let wind: WindInfo

        enum CodingKeys: String, CodingKey {
            case dateText = "dt_txt"
            case main
            case weather
            case wind
        }
    }

    struct MainInfo: Codable {
        let temp: Double
        let feelsLike: Double
        let humidity: Int

        enum CodingKeys: String, CodingKey {
            case temp
            case feelsLike = "feels_like"
            case humidity
        }
    }

    struct WeatherInfo: Codable {
        let main: String
        let description: String
        let icon: String
    }

    struct WindInfo: Codable {
        let speed: Double
    }

    struct ForecastCity: Codable {
        let name: String
        let country: String
    }
}
