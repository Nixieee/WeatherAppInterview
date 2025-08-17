//
//  FavoritesListView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import SwiftUI

struct FavoritesListView: View {
    @Namespace private var namespace
    @State private var locationManager = LocationManager()
    @State private var selectedLocation: Location?

    var body: some View {
        List {
            ForEach(locationManager.availableLocations) { location in
                FavoriteLocationRow(location: location)
                    .matchedTransitionSource(id: location, in: namespace)
                    .onTapGesture {
                        selectedLocation = location
                        locationManager.saveSelectedLocation(selectedLocation: location)
                    }
            }
        }
        .navigationTitle("Weather")
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(item: $selectedLocation) { location in
            WeatherDetailView(location: location)
                .navigationTransition(.zoom(sourceID: location, in: namespace))
        }
        .onFirstAppear {
            if selectedLocation == nil {
                selectedLocation = locationManager.selectedLocation
            }
        }
    }
}
