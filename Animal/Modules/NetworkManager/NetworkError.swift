//
//  NetworkError.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case invalidData
    case invalidResponse
    case invalidStatusCode(Int)
    case decodingError(Error)
    case unknown(Error)
}
