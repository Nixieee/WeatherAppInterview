//
//  ContentView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import SwiftUI

struct ContentView: View {
    @State var viewModel = WeatherViewModel()

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
            await viewModel.fetchForecast()
        }
    }
}

#Preview {
    ContentView()
}
