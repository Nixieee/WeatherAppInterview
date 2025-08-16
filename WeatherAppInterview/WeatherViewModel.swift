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
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient.shared) {
        self.apiClient = apiClient
    }

    //Sofia (lat: 42,70, lon: 23,32)

    func fetchForecast() async {
        self.isLoading = true
        do {
            let result = try await apiClient.sendRequest(endpoint: ForecastRequest(latitude: 42.70, longitude: 23.32), responseObject: WeatherDTO.self)
            print(result)
            self.isLoading = false
        } catch {
            self.isLoading = false
        }
    }
}
