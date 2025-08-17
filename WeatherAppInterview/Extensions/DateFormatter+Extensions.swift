//
//  DateFormatter+Extensions.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 17.08.25.
//


import Foundation

extension DateFormatter {
    /// Shared formatters for weather app date parsing and display
    enum Weather {
        /// Parses ISO 8601 date strings like "2025-08-17T09:00"
        static let input: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd'T'HH:mm"
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.timeZone = TimeZone.current
            return formatter
        }()
        
        /// Formats time as "09:00"
        static let time: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm"
            formatter.locale = Locale.current
            return formatter
        }()
        
        /// Formats day as "Mon", "Tue", etc.
        static let dayShort: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "E"
            formatter.locale = Locale.current
            return formatter
        }()
        
        /// Formats full date as "Aug 17"
        static let monthDay: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "MMM d"
            formatter.locale = Locale.current
            return formatter
        }()
    }
}

// MARK: - Convenience Extensions
extension DateFormatter.Weather {
    /// Safely parses a weather API date string
    static func parseWeatherDate(_ dateString: String) -> Date? {
        return input.date(from: dateString)
    }
}
