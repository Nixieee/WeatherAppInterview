//
//  WeatherViewModel.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

protocol WeatherViewModelProtocol {
    var isLoading: Bool { get }
    var hourlyForecasts: [HourlyForecast] { get }
    var errorType: WeatherViewModelError? { get }

    func fetchForecast(for location: Location) async
}

@Observable
class WeatherViewModel: WeatherViewModelProtocol {
    private var forecastModel: ForecastModel?
    private(set) var isLoading: Bool = false
    private(set) var hourlyForecasts: [HourlyForecast] = []
    private(set) var errorType: WeatherViewModelError?

    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient.shared) {
        self.apiClient = apiClient
    }

    func fetchForecast(for location: Location) async {
        isLoading = true
        errorType = nil

        do {
            let result = try await apiClient.sendRequest(
                endpoint: ForecastRequest(
                    latitude: location.latitude,
                    longitude: location.longitude
                ),
                responseObject: WeatherDTO.self
            )
            let forecastModel = ForecastModel(dto: result.hourly)
            self.forecastModel = forecastModel
            hourlyForecasts = forecastModel.hourlyForecasts
            isLoading = false
        } catch {
            self.errorType = .unableToFetchForecast
            isLoading = false
        }
    }
}
