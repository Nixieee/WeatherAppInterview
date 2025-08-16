//
//  Endpoint.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

protocol Endpoint {
    var scheme: String { get }
    var host: String { get }
    var path: String { get }
    var queryItems: [URLQueryItem]? { get }
    var method: HTTPMethod { get }
    var header: [String: String]? { get }
    var body: [String: Any]? { get }
}

extension Endpoint {
    var scheme: String {
        "https"
    }

    var host: String {
        "api.open-meteo.com"
    }

    var header: [String: String]? {
        let headerValues = ["Accept": "application/json",
                            "Content-Type": "application/json"
        ]
        return headerValues
    }

    func asURLRequest() throws -> URLRequest {
        var urlRequest: URLRequest
        do {
            let url = try url
            urlRequest = URLRequest(url: url)
        } catch let error {
            throw error
        }
        urlRequest.httpMethod = method.rawValue
        urlRequest.allHTTPHeaderFields = header
        do {
            let bodyData = try serializedBody
            urlRequest.httpBody = bodyData
        } catch let error {
            throw error
        }
        return urlRequest
    }

    private var serializedBody: Data {
        get throws {
            guard let body = body else {
                return Data()
            }
            do {
                return try JSONSerialization.data(withJSONObject: body, options: [])
            } catch {
                throw APIError(status: "Encoding error", message: "Error encoding http body")
            }
        }
    }

    private var url: URL {
        get throws {
            var urlComponents = URLComponents()
            urlComponents.scheme = scheme
            urlComponents.host = host
            urlComponents.path = path
            if let queryItems = queryItems {
                urlComponents.queryItems = queryItems
            }
            guard let url = urlComponents.url else {
                throw APIError(status: "URL error", message: "Wrong URL components")
            }
            return url
        }
    }
}
