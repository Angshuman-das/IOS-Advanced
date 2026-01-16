//
//  HomeTarget.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation

enum HomeTarget {
    case getProducts
}

extension HomeTarget: NetworkTarget {
    var baseURL: URL {
        URLConstants.baseURL
    }
    
    var path: String {
        switch self {
        case .getProducts:
            return "/products"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .getProducts:
            return .get
        }
    }
    
    var headers: StringParams? {
        nil
    }
    
    var query: Params? {
        nil
    }
    
    var body: Params? {
        nil
    }
    
    
}
