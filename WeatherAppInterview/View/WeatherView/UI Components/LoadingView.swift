//
//  LoadingView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
            Text("Loading weather data...")
                .foregroundColor(.secondary)
        }
    }
}