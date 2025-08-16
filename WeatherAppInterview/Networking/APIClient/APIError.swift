//
//  APIError.swift
//  WeatherAppInterview
//
//  Created by Nikolay Kalchev on 16.08.25.
//

import Foundation

struct APIError: Error {
    var httpStatusCode: Int = 0
    var status: String = ""
    var message: String = ""
    private enum CodingKeys: String, CodingKey {
        case status
        case messages
    }
}

extension APIError: Decodable {
    init(from decoder: Decoder) throws {
        let errorContainer = try decoder.container(keyedBy: CodingKeys.self)
        status = try errorContainer.decode(String.self, forKey: CodingKeys.status)
        let messagesArray: [String] = try errorContainer.decodeIfPresent([String].self, forKey: CodingKeys.messages) ?? []
        message = messagesArray.joined(separator: ";")
    }
}
