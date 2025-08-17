//
//  ErrorView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct ErrorView: View {
    let error: String
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("Weather Unavailable", systemImage: "exclamationmark.triangle")
        } description: {
            Text(error)
        } actions: {
            Button("Try Again") {
                retry()
            }
            .buttonStyle(.borderedProminent)
        }
    }
}