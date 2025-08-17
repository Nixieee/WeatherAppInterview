//
//  SectionHeaderView.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//


import SwiftUI

struct SectionHeaderView: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundColor(.primary)
    }
}