//
//  WeatherDetailView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct WeatherDetailView: View {
    let location: Location
    @State private var viewModel = WeatherViewModel()
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 0) {

            if viewModel.isLoading {
                LoadingView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let error = viewModel.errorType {
                ErrorView(error: error.errorMessage) {
                    Task {
                        await viewModel.fetchForecast(for: location)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                WeatherListView(forecasts: viewModel.hourlyForecasts)
            }
        }
        .navigationBarBackButtonHidden()
        .navigationTitle(location.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "list.bullet")
                }

            }
        }
        .task {
            await viewModel.fetchForecast(for: location)
        }
        .refreshable {
            await viewModel.fetchForecast(for: location)
        }
    }
}
