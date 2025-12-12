//
//  HeaderDetails.swift
//  Pokedex
//
//  Created by Artur Freitas on 11/12/25.
//

import SwiftUI

struct HeaderDetails<Content: View>: View {
    var color: Color = .dark
    var content: () -> Content
    
    init(color: Color, content: @escaping () -> Content) {
        self.color = color
        self.content = content
    }
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                Rectangle()
                    .fill(color)
                    .frame(height: geometry.size.height * 0.4)
                    .cornerRadius(60)
                    .ignoresSafeArea()
                content()
            }
        }
    }
}

#Preview {
    HeaderDetails(color: .bug) {
        Text("preview")
    }
}
