//
//  Product.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation

struct Product: Decodable {
    var id: String
    var name: String
    var price: String
    private var image: String
    var description: String
    
    var imageURL: URL {
        URL(string: image) ?? URL(fileURLWithPath: "")
    }
}
