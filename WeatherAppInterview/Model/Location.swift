//
//  Location.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct Location: Codable, Identifiable, Equatable, Hashable {
    var id = UUID()
    let name: String
    let latitude: Double
    let longitude: Double
    
    static func == (lhs: Location, rhs: Location) -> Bool {
        lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }
}
