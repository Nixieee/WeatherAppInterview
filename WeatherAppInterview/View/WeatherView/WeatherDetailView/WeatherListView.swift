//
//  WeatherListView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct WeatherListView: View {
    let forecasts: [HourlyForecast]

    var body: some View {
        List {
            ForEach(groupedForecasts, id: \.key) { day, dayForecasts in
                Section(header: SectionHeaderView(title: day)) {
                    ForEach(dayForecasts) { forecast in
                        HourlyForecastRow(forecast: forecast)
                    }
                }
            }
        }
        .listStyle(InsetGroupedListStyle())
    }

    private var groupedForecasts: [(key: String, value: [HourlyForecast])] {
        let grouped = Dictionary(grouping: forecasts) { forecast in
            guard let date = forecast.date else { return "N/A" }
            return date.weatherMonthDayString
        }

        return grouped.sorted { first, second in
            guard let firstDate = first.value.first?.date,
                  let secondDate = second.value.first?.date else {
                return false
            }
            return firstDate < secondDate
        }
    }
}
