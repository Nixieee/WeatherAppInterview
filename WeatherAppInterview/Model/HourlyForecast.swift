//
//  HourlyForecast.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct HourlyForecast: Identifiable {
    let id = UUID()
    let time: String
    let weatherDescription: String
    let weatherIcon: String
    let temperature: Double
    let windSpeed: Double

    // Formatted data ready to be used in UI.
    let displayTime: String
    let displayDay: String
    let date: Date?

    init(time: String, weatherDescription: String, weatherIcon: String, temperature: Double, windSpeed: Double) {
        self.time = time
        self.temperature = temperature
        self.windSpeed = windSpeed
        self.weatherDescription = weatherDescription
        self.weatherIcon = weatherIcon

        self.date = DateFormatter.Weather.parseWeatherDate(time)

        if let date = self.date {
            self.displayTime = date.weatherTimeString
            self.displayDay = date.weatherDayString
        } else {
            self.displayTime = "N/A"
            self.displayDay = "N/A"
        }
    }
}
