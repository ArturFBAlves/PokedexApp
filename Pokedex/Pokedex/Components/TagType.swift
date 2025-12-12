//
//  TagType.swift
//  Pokedex
//
//  Created by Artur Freitas on 12/12/25.
//

import SwiftUI

struct TagType: View {
    let color: Color
    let icon: Image
    let text: String
    
    init(type: TypePokemon) {
        self.color = type.getColor()
        self.icon = type.getIcon()
        self.text = type.getText().capitalized
    }
    
    var body: some View {
        HStack {
            icon
                .frame(.medium)
            Text(text)
                .foregroundColor(.white)
        }
        .padding(.small)
        .frame(width: 100 ,height: 20)
        .background(color)
        .cornerRadius(.small)
        
    }
}

#Preview {
    TagType(type: TypePokemon.fire)
}
