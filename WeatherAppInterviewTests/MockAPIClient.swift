//
//  MockAPIClient.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 17.08.25.
//

import XCTest
@testable import WeatherAppInterview

final class MockAPIClient: APIClientProtocol {
    var result: Result<Decodable, Error>?

    func sendRequest<T>(
        endpoint: Endpoint,
        responseObject: T.Type
    ) async throws -> T where T: Decodable {
        switch result {
        case .success(let value):
            guard let typedValue = value as? T else {
                fatalError("Type mismatch in MockAPIClient")
            }
            return typedValue
        case .failure(let error):
            throw error
        case .none:
            fatalError("Result not set in MockAPIClient")
        }
    }
}
