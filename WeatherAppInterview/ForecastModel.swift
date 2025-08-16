//
//  ForecastModel.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct ForecastModel {
    let time: [String]
    let weathercode: [Int]
    let temperature: [Double]
    let windspeed: [Double]

    init(dto: HourlyDTO) {
        self.time = dto.time
        self.weathercode = dto.weathercode
        self.temperature = dto.temperature2M
        self.windspeed = dto.windspeed10M
    }
}


//The UI should be a list, with each item displaying the following information:
//Time
//Weather type value (Refer to Weather variable documentation at the bottom of this )
//Temperature
//Windspeed
