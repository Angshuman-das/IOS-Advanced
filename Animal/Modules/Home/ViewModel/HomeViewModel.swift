//
//  HomeViewModel.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import Foundation
import Combine

protocol HomeViewModelProtocol: ObservableObject {
    var products: [Product] { get }
    
    func fetchProducts(_ target: HomeTarget) async throws
}


class HomeViewModel: HomeViewModelProtocol {
    @Published var products: [Product] = []
    
    private var networkManager: NetworkManagerProtocol
    private var requestGenerator: RequestGeneratorProtocol
    
    init(networkManager: NetworkManagerProtocol = NetworkManager(),
         requestGenerator: RequestGeneratorProtocol = RequestGenerator()) {
        self.networkManager = networkManager
        self.requestGenerator = requestGenerator
    }
    
    func fetchProducts(_ target: HomeTarget) async {
        do {
            let products: [Product] = try await networkManager.request(target, requestGenerator: requestGenerator)
            self.products = products
            print(products)
        } catch {
            print(error)
        }
    }
}
