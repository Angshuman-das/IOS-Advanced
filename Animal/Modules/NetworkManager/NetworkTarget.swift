//
//  NetworkTarget.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}

protocol NetworkTarget {
    var baseURL: URL { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: StringParams? { get }
    var query: Params? { get }
    var body: Params? { get }
}
