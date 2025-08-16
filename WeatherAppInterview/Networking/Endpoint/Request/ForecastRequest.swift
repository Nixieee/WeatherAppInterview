//
//  ForecastRequest.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct ForecastRequest: Endpoint {
    var latitude: Double
    var longitude: Double

    var path: String {
        "/v1/forecast"
    }

    var queryItems: [URLQueryItem]? {
        [
            URLQueryItem(name: "latitude", value: "\(latitude)"),
            URLQueryItem(name: "longitude", value: "\(longitude)"),
            URLQueryItem(name: "hourly", value: "temperature_2m,weather_code,wind_speed_10m"),
        ]
    }

    var method: HTTPMethod {
        .get
    }

    var body: [String : Any]?
}

//Sofia:
//https://api.open-meteo.com/v1/forecast?latitude=42.70&longitude=23.32&hourly=temperature_2m,weathercode,windspeed_10m

