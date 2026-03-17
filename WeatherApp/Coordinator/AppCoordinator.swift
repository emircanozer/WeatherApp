//
//  Coordinator.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation
import UIKit

final class AppCoordinator: Coordinator {
    var navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let homeVC = HomeViewController()
        homeVC.coordinator = self

        navigationController.pushViewController(homeVC, animated: true)
    }

    func goDetail(currentWeather: CurrentWeatherResponse, forecast: ForecastResponse) {
        let detailViewModel = DetailViewModel(
            currentWeather: currentWeather,
            forecast: forecast
        )
        let detailVC = DetailViewController(viewModel: detailViewModel)
        detailVC.coordinator = self

        navigationController.pushViewController(detailVC, animated: true)
    }
}
