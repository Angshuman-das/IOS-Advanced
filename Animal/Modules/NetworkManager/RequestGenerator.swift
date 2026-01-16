//
//  RequestGenerator.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation

protocol RequestGeneratorProtocol {
    func generate(_ target: NetworkTarget) throws -> URLRequest
}

class RequestGenerator: RequestGeneratorProtocol {
    func generate(_ target: NetworkTarget) throws -> URLRequest {
        guard var urlComponent = URLComponents(url: target.baseURL.appending(path: target.path), resolvingAgainstBaseURL: true) else {
            throw NetworkError.invalidURL
        }
        
        if let queryParam = target.query {
            urlComponent.queryItems = queryParam.map { URLQueryItem(name: $0.key, value: "\($0.value)") }
        }
        
        guard let url = urlComponent.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = target.method.rawValue
        request.allHTTPHeaderFields = target.headers
        
        if let body = target.body {
            do {
                request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
            } catch {
                throw NetworkError.unknown(error)
            }
        }
        
        return request
    }
}
