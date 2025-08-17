//
//  ForecastModel.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct ForecastModel {
    private(set) var hourlyForecasts: [HourlyForecast] = []

    init(dto: HourlyDTO) {
        self.hourlyForecasts = transformToHourlyForecasts(dto: dto)
    }

    private func transformToHourlyForecasts(dto: HourlyDTO) -> [HourlyForecast] {
        guard dto.time.count == dto.weathercode.count,
              dto.time.count == dto.temperature2M.count,
              dto.time.count == dto.windspeed10M.count else {
            return []
        }

        return (0..<dto.time.count).map { index in
            let weatherInfo = WeatherCodeMapper.mapWeatherCode(dto.weathercode[index])

            return HourlyForecast(
                time: dto.time[index],
                weatherDescription: weatherInfo.description,
                weatherIcon: weatherInfo.icon,
                temperature: dto.temperature2M[index],
                windSpeed: dto.windspeed10M[index]
            )
        }
    }
}
