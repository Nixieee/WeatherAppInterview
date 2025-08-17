//
//  WeatherView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import SwiftUI

struct WeatherView: View {
    var body: some View {
        NavigationStack {
            FavoritesListView()
        }
    }
}

#Preview {
    WeatherView()
}
