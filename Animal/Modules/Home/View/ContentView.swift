//
//  ContentView.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import SwiftUI

struct ContentView<VM: HomeViewModelProtocol>: View {
    @StateObject var viewModel: VM
    
    init(viewModel: VM = HomeViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 24) {
                ForEach(viewModel.products, id: \.id) { product in
                    ProductRow(product: product)
                        .frame(height: 140)
                        .padding(.horizontal)
                }
            }
            .padding(.vertical, 8)
        }
        .task {
            do {
                try await viewModel.fetchProducts(.getProducts)
            } catch {
                // handle error
            }
        }
    }

}

struct ProductRow: View {
    let product: Product

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text(product.name)
                    .font(.headline)
                    .lineLimit(1)

                Text(product.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)

                Text("Rs: \(product.price)")
                    .font(.subheadline)
                    .bold()
            }

            Spacer()

            ProductImageView(url: product.imageURL)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 1)
    }
}

struct ProductImageView: View {
    let url: URL?

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure:
                Color.gray.opacity(0.3)
            default:
                ProgressView()
            }
        }
        .frame(width: 120, height: 120)
        .clipped()
        .cornerRadius(10)
    }
}


#Preview {
    ContentView()
}
