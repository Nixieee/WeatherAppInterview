//
//  LocationManager.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

@Observable
class LocationManager {
    static let shared = LocationManager()
    
    let availableLocations = [
        Location(name: "Sofia", latitude: 42.70, longitude: 23.32),
        Location(name: "Plovdiv", latitude: 42.15, longitude: 24.75),
        Location(name: "Burgas", latitude: 42.51, longitude: 27.47)
    ]
    
    private(set) var selectedLocation: Location
    
    private init() {
        if let savedLocation = Self.loadSelectedLocation() {
            selectedLocation = savedLocation
        } else {
            selectedLocation = availableLocations[0]
        }
    }
    
    func selectLocation(_ location: Location) {
        selectedLocation = location
        saveSelectedLocation()
    }
    
    private func saveSelectedLocation() {
        UserDefaults.standard.set(selectedLocation.latitude, forKey: "selectedLatitude")
        UserDefaults.standard.set(selectedLocation.longitude, forKey: "selectedLongitude")
    }
    
    private static func loadSelectedLocation() -> Location? {
        let lat = UserDefaults.standard.double(forKey: "selectedLatitude")
        let lon = UserDefaults.standard.double(forKey: "selectedLongitude")

        guard lat != 0 || lon != 0 else { return nil }

        return LocationManager.shared.availableLocations.first(where: { $0.latitude == lat && $0.longitude == lon })
    }
}
