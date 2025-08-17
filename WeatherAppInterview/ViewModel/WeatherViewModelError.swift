//
//  WeatherViewModelError.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 17.08.25.
//

import Foundation

enum WeatherViewModelError {
    case unableToFetchForecast

    var errorMessage: String {
        switch self {
        case .unableToFetchForecast:
            "There was an error while trying to fetch forecast. Try again later."
        }
    }
}

