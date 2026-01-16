//
//  GridView.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import SwiftUI

struct GridView: View {
    let items = Array(0...12)
    
    let coloumn = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Categories")
                .font(.title2)
                .bold()
                .padding(.horizontal)
            
            LazyVGrid(columns: coloumn, spacing: 16) {
                ForEach(items, id: \.self) { item in
                    RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.green)
                                            .frame(height: 120)
                                            .overlay(
                                                Text("Grid \(item)")
                                                    .foregroundColor(.white)
                                                    .bold()
                                            )
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    GridView()
}
