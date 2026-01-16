//
//  CarouselView.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import SwiftUI

struct CarouselView: View {
    let items = Array(1...10)
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Featured")
                .font(.title2)
                .bold()
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 16) {
                    ForEach(items, id: \.self) { item in
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.blue)
                            .frame(width: 260, height: 260)
                            .overlay {
                                Text("Item \(item)")
                                    .foregroundStyle(.white)
                                    .bold()
                            }
                    }
                }
                .padding(.horizontal)
            }

        }
    }
}

#Preview {
    CarouselView()
}
