//
//  WeatherCodeMapper.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct WeatherCodeMapper {
    static func mapWeatherCode(_ code: Int) -> (description: String, icon: String) {
        switch code {
        case 0:
            return ("Clear sky", "sun.max")
        case 1:
            return ("Mainly clear", "sun.max")
        case 2:
            return ("Partly cloudy", "cloud.sun")
        case 3:
            return ("Overcast", "cloud")
        case 45, 48:
            return ("Fog", "cloud.fog")
        case 51, 53, 55:
            return ("Drizzle", "cloud.drizzle")
        case 56, 57:
            return ("Freezing Drizzle", "cloud.sleet")
        case 61, 63, 65:
            return ("Rain", "cloud.rain")
        case 66, 67:
            return ("Freezing Rain", "cloud.hail")
        case 71, 73, 75:
            return ("Snow", "cloud.snow")
        case 77:
            return ("Snow grains", "cloud.snow")
        case 80, 81, 82:
            return ("Rain showers", "cloud.heavyrain")
        case 85, 86:
            return ("Snow showers", "cloud.snow")
        case 95:
            return ("Thunderstorm", "cloud.bolt")
        case 96, 99:
            return ("Thunderstorm with hail", "cloud.bolt.rain")
        default:
            return ("Unknown", "questionmark.circle")
        }
    }
}
