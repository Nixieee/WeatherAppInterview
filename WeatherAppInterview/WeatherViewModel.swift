//
//  WeatherViewModel.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

@Observable
class WeatherViewModel {
    private(set) var isLoading: Bool = false
    private(set) var forecastModel: ForecastModel?
    private(set) var error: String?

    private let apiClient: APIClientProtocol
    private let locationManager = LocationManager.shared

    var selectedLocation: Location {
        locationManager.selectedLocation
    }

    var availableLocations: [Location] {
        locationManager.availableLocations
    }

    init(apiClient: APIClientProtocol = APIClient.shared) {
        self.apiClient = apiClient
    }

    func selectLocation(_ location: Location) {
        locationManager.selectLocation(location)
        Task {
            await fetchForecast()
        }
    }

    func fetchForecast() async {
        self.isLoading = true
        self.error = nil

        do {
            let result = try await apiClient.sendRequest(
                endpoint: ForecastRequest(
                    latitude: selectedLocation.latitude,
                    longitude: selectedLocation.longitude
                ),
                responseObject: WeatherDTO.self
            )
            forecastModel = .init(dto: result.hourly)
            self.isLoading = false
        } catch {
            self.error = error.localizedDescription
            self.isLoading = false
        }
    }
}
