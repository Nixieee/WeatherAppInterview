//
//  APIClient.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

protocol APIClientProtocol {
    func sendRequest<T: Decodable>(endpoint: Endpoint, responseObject: T.Type) async throws -> T
}

final class APIClient: APIClientProtocol {
    static let shared = APIClient()
    private init () {}

    var session: URLSession {
        let configuration = URLSessionConfiguration.default
        return URLSession(configuration: configuration)
    }

    func sendRequest<T>(endpoint: Endpoint, responseObject: T.Type) async throws -> T where T: Decodable {
        do {
            let urlRequest = try endpoint.asURLRequest()
            let (data, response) =  try await session.data(for: urlRequest)
            return try self.manageResponse(data: data, response: response)
        } catch let error as APIError {
            throw error
        } catch {
            throw APIError(status: "Error", message: "Unknown API Error \(error.localizedDescription)")
        }
    }

    private func manageResponse<T: Decodable>(data: Data, response: URLResponse) throws -> T {
        guard let response = response as? HTTPURLResponse else {
            throw APIError(status: "Response Error", message: "Invalid HTTP response")
        }

        switch response.statusCode {
        case 200...299:
            do {
                let decoder = JSONDecoder()
                print(String(data: data, encoding: .utf8))
                return try decoder.decode(T.self, from: data)
            } catch {
                print(error)
                throw APIError(status: "Decoding Data Error", message: "Cannot decode response.")
            }
        default:
            guard let decodedError = try? JSONDecoder().decode(APIError.self, from: data) else {
                throw APIError(
                    httpStatusCode: response.statusCode,
                    message: "Unknown API Error"
                )
            }
            throw APIError(
                httpStatusCode: response.statusCode,
                status: decodedError.status,
                message: decodedError.message
            )
        }
    }
}
