//
//  MultiSectionView.swift
//  Animal
//
//  Created by Angshuman on 16/01/26.
//

import SwiftUI

struct MultiSectionView: View {
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 32) {
                CarouselView()
                GridView()
                ListView()
            }
            .padding(.vertical)
        }
    }
}

#Preview {
    MultiSectionView()
}
