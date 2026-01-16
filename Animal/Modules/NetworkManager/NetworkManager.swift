//
//  NetworkManager.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation

protocol NetworkManagerProtocol {
    func request<T: Decodable>(_ target: NetworkTarget, requestGenerator: RequestGeneratorProtocol) async throws -> T
}

class NetworkManager: NetworkManagerProtocol {
    func request<T>(_ target: NetworkTarget, requestGenerator: RequestGeneratorProtocol) async throws -> T where T : Decodable {
        var request: URLRequest
        
        do {
            request = try requestGenerator.generate(target)
        } catch {
            throw error
        }
        
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw NetworkError.invalidData
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard httpResponse.statusCode == 200 else {
            throw NetworkError.invalidStatusCode(httpResponse.statusCode)
        }
        
        do {
            let decodedResponse: T = try JSONDecoder().decode(T.self, from: data)
            
            return decodedResponse
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}
