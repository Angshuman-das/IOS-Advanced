//
//  ListView.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import SwiftUI

struct ListView: View {
    let items = Array(1...20)

    var body: some View {
        VStack(alignment: .leading) {
            Text("Recommended")
                .font(.title2)
                .bold()
                .padding(.horizontal)

            LazyVStack(spacing: 12) {
                ForEach(items, id: \.self) { item in
                    HStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.orange)
                            .frame(width: 60, height: 60)

                        Text("List Item \(item)")
                            .font(.headline)

                        Spacer()
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
            }
        }
    }
}


#Preview {
    ListView()
}
