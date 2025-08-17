//
//  FavoriteLocationRow.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct FavoriteLocationRow: View {
    let location: Location

    var body: some View {
        HStack {
            Text(location.name)
                .font(.title2)
                .fontWeight(.medium)
            Spacer()
        }
        .contentShape(Rectangle())
        .padding(.vertical, 8)
    }
}
