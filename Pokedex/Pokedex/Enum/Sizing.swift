//
//  Sizing.swift
//  Pokedex
//
//  Created by Artur Freitas on 12/12/25.
//

import CoreFoundation

enum Sizing {
    case small
    case medium
    case large
    
    var value: CGFloat {
        switch self {
        case .small: return 8
        case .medium: return 16
        case .large: return 32
        }
    }
}
