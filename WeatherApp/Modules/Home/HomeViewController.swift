//
//  HomeViewController.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import UIKit

@MainActor
class HomeViewController: UIViewController {
    weak var coordinator: AppCoordinator?
    private let viewModel: HomeViewModel

    private let cityTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter city name"
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .words
        textField.returnKeyType = .search
        return textField
    }()

    private let searchButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Search Weather", for: .normal)
        button.configuration = .filled()
        return button
    }()

    private let detailButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show Details", for: .normal)
        button.configuration = .tinted()
        button.isEnabled = false
        return button
    }()

    private let activityIndicator = UIActivityIndicatorView(style: .large)

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.textAlignment = .left
        label.font = .systemFont(ofSize: 16)
        return label
    }()

    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    convenience init() {
        self.init(viewModel: HomeViewModel())
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Weather"

        setupUI()
        setupActions()
        bindViewModel()
        render()
    }

    private func setupUI() {
        let stackView = UIStackView(arrangedSubviews: [
            cityTextField,
            searchButton,
            detailButton,
            activityIndicator,
            resultLabel
        ])

        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .fill

        activityIndicator.hidesWhenStopped = true

        view.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    private func setupActions() {
        searchButton.addTarget(self, action: #selector(searchTapped), for: .touchUpInside)
        detailButton.addTarget(self, action: #selector(detailTapped), for: .touchUpInside)
        cityTextField.delegate = self
    }

    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] in
            self?.render()
        }
    }

    @objc
    private func searchTapped() {
        searchWeather()
    }

    @objc
    private func detailTapped() {
        guard
            let currentWeather = viewModel.currentWeather,
            let forecast = viewModel.forecast
        else {
            return
        }

        coordinator?.goDetail(currentWeather: currentWeather, forecast: forecast)
    }

    private func searchWeather() {
        Task { [weak self] in
            guard let self else { return }
            await viewModel.fetchWeather(for: cityTextField.text ?? "")
        }
    }

    private func render() {
        if viewModel.isLoading {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }

        detailButton.isEnabled = viewModel.currentWeather != nil && viewModel.forecast != nil

        if let errorMessage = viewModel.errorMessage {
            resultLabel.text = errorMessage
            resultLabel.textColor = .systemRed
            return
        }

        resultLabel.textColor = .label
        resultLabel.text = makeResultText()
    }

    private func makeResultText() -> String {
        guard let currentWeather = viewModel.currentWeather else {
            return "Search for a city to see the weather."
        }

        let currentDescription = currentWeather.weather.first?.description ?? "-"
        let forecastPreview = viewModel.forecast?.list.prefix(3).map {
            let description = $0.weather.first?.description ?? "-"
            return "\($0.dateText): \($0.main.temp)°C, \(description)"
        }.joined(separator: "\n") ?? "No forecast data."

        return """
        City: \(currentWeather.name), \(currentWeather.sys.country)
        Temperature: \(currentWeather.main.temp)°C
        Feels Like: \(currentWeather.main.feelsLike)°C
        Humidity: \(currentWeather.main.humidity)%
        Wind: \(currentWeather.wind.speed) m/s
        Description: \(currentDescription)

        Forecast:
        \(forecastPreview)
        """
    }
}

extension HomeViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        searchWeather()
        return true
    }
}
