//
//  TypeColor.swift
//  Pokedex
//
//  Created by Artur Freitas on 12/12/25.
//

import SwiftUICore

enum TypePokemon: String, CaseIterable {
    case normal
    case fire
    case water
    case grass
    case electric
    case ice
    case bug
    case poison
    case ground
    case flying
    case psychic
    case dark
    case steel
    case fairy
    
    func getColor() -> Color {
        switch self {
        case .normal:
            return Color("Normal")
        case .fire:
            return Color("Fire")
        case .water:
            return Color("Water")
        case .grass:
            return Color("Grass")
        case .electric:
            return Color("Eletric")
        case .ice:
            return Color("Ice")
        case .bug:
            return Color("Bug")
        case .poison:
            return Color("Poison")
        case .ground:
            return Color("Ground")
        case .flying:
            return Color("Flying")
        case .psychic:
            return Color("Psychic")
        case .dark:
            return Color("Dark")
        case .steel:
            return Color("Steel")
        case .fairy:
            return Color("Fairy")
        }
    }
    
    func getIcon() -> Image {
        switch self {
        case .normal:
            return Image("normal")
        case .fire:
            return Image("fire")
        case .water:
            return Image("water")
        case .grass:
            return Image("grass")
        case .electric:
            return Image("electric")
        case .ice:
            return Image("ice")
        case .bug:
            return Image("bug")
        case .poison:
            return Image("poison")
        case .ground:
            return Image("ground")
        case .flying:
            return Image("flying")
        case .psychic:
            return Image("psychic")
        case .dark:
            return Image("dark")
        case .steel:
            return Image("steel")
        case .fairy:
            return Image("fairy")
        }
    }
    
    func getText() -> String {
        return self.rawValue
    }
}
