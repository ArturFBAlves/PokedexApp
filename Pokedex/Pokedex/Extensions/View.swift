//
//  View.swift
//  Pokedex
//
//  Created by Artur Freitas on 12/12/25.
//

import SwiftUICore

extension View {
    func padding(_ size: Sizing) -> some View {
        self.padding(size.value)
    }
    
    func cornerRadius(_ size: Sizing) -> some View {
        self.clipShape(RoundedRectangle(cornerRadius: size.value))
    }
    

    
}
