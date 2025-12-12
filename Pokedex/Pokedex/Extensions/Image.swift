//
//  Image.swift
//  Pokedex
//
//  Created by Artur Freitas on 12/12/25.
//

import SwiftUICore

extension Image {
    func frame(_ size: Sizing) -> some View {
        self
            .resizable()
            .frame(width: size.value, height: size.value)
    }
}
