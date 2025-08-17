//
//  WeatherViewModelTests.swift
//  WeatherAppInterviewTests
//
//  Created by Nikolay Kalchev on 17.08.25.
//

import XCTest
@testable import WeatherAppInterview

final class WeatherViewModelTests: XCTestCase {
    var mockAPIClient: MockAPIClient!
    var viewModel: WeatherViewModel!

    override func setUp() {
        super.setUp()
        mockAPIClient = MockAPIClient()
        viewModel = WeatherViewModel(apiClient: mockAPIClient)
    }

    override func tearDown() {
        mockAPIClient = nil
        viewModel = nil
        super.tearDown()
    }

    func makeMockDTO() -> WeatherDTO {
        return WeatherDTO(
            latitude: 40.0,
            longitude: -74.0,
            generationtimeMS: 0.1,
            utcOffsetSeconds: 0,
            timezone: "GMT",
            timezoneAbbreviation: "GMT",
            elevation: 10,
            hourlyUnits: HourlyUnits(
                time: "iso8601",
                temperature2M: "°C",
                weathercode: "wmo code",
                windspeed10M: "km/h"
            ),
            hourly: HourlyDTO(
                time: ["2025-08-17T10:00:00Z"],
                temperature2M: [25.0],
                weathercode: [1],
                windspeed10M: [5.0]
            )
        )
    }

    func testFetchForecast_Success() async {
        // Given
        mockAPIClient.result = .success(makeMockDTO())

        // When
        await viewModel.fetchForecast(for: Location(name: "test", latitude: 40.0, longitude: -74.0))

        // Then
        XCTAssertFalse(viewModel.isLoading, "isLoading should be false after fetch finishes")
        XCTAssertNil(viewModel.errorType, "errorType should be nil on success")
        XCTAssertEqual(viewModel.hourlyForecasts.count, 1, "Should have one forecast entry")
        XCTAssertEqual(viewModel.hourlyForecasts.first?.temperature, 25.0, "Temperature should match DTO")
    }

    func testFetchForecast_Failure() async {
        // Given
        mockAPIClient.result = .failure(APIError(status: "Error", message: "Network error"))

        // When
        await viewModel.fetchForecast(for: Location(name: "test", latitude: 40.0, longitude: -74.0))

        // Then
        XCTAssertFalse(viewModel.isLoading, "isLoading should be false after failure")
        XCTAssertEqual(viewModel.errorType, .unableToFetchForecast, "errorType should be set on failure")
        XCTAssertTrue(viewModel.hourlyForecasts.isEmpty, "hourlyForecasts should be empty on failure")
    }
}
