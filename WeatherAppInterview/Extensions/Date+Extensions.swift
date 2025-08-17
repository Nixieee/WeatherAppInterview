//
//  Date+Extensions.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 17.08.25.
//

import Foundation

extension Date {
    /// Formats date for weather display
    var weatherTimeString: String {
        return DateFormatter.Weather.time.string(from: self)
    }

    var weatherDayString: String {
        return DateFormatter.Weather.dayShort.string(from: self)
    }

    var weatherMonthDayString: String {
        return DateFormatter.Weather.monthDay.string(from: self)
    }
}

