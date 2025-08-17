//
//  HourlyForecastRow.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct HourlyForecastRow: View {
    let forecast: HourlyForecast

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 2) {
                Text(forecast.displayTime)
                    .font(.system(.body, design: .monospaced))
                    .fontWeight(.medium)
                Text(forecast.displayDay)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            HStack(spacing: 8) {
                Image(systemName: forecast.weatherIcon)
                    .foregroundColor(weatherIconColor)
                    .font(.title2)
                    .frame(width: 24, height: 24)

                VStack(alignment: .leading, spacing: 2) {
                    Text(forecast.weatherDescription)
                        .lineLimit(2)
                        .font(.body)
                    Text("Weather")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(forecast.temperature.formatted(.number.precision(.fractionLength(0))))°C")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("Temperature")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            VStack(alignment: .trailing, spacing: 2) {
                HStack(spacing: 4) {
                    Image(systemName: "wind")
                        .font(.caption)
                    Text(forecast.windSpeed.formatted(.number.precision(.fractionLength(0))))
                        .font(.body)
                        .fontWeight(.medium)
                }
                Text("km/h")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
    }

    private var weatherIconColor: Color {
        switch forecast.weatherIcon {
        case let icon where icon.contains("sun"):
            return .orange
        case let icon where icon.contains("cloud"):
            return .gray
        case let icon where icon.contains("rain"):
            return .blue
        case let icon where icon.contains("snow"):
            return .cyan
        default:
            return .primary
        }
    }
}
