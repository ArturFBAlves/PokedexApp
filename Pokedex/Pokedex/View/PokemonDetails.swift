//
//  PokemonDetails.swift
//  Pokedex
//
//  Created by Artur Freitas on 21/10/25.
//
import SwiftUI
import PokemonAPI

struct PokemonDetails: View {
    @State var sprite: String?

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                VStack {
                    if let sprite {
                        AsyncImage(url: URL(string: sprite)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 150, height: 150)
                        } placeholder: {
                            ProgressView()
                        }
                        
                    } else {
                        Text("Loading...")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                }
                .background(.blue)

                Button("Fetch Pokémon") {
                    Task {
                        let pokemonAPI = PokemonAPI()
                        do {
                            
                            let poke = try await pokemonAPI.pokemonService.fetchPokemonList()
                            print(poke)
                            let pokemon = try await pokemonAPI.pokemonService.fetchPokemon("bulbasaur")
                            print("Sprite:", pokemon.sprites?.frontShiny ?? "none")

                            self.sprite = pokemon.sprites?.frontShiny
                        } catch {
                            print("Erro:", error.localizedDescription)
                        }
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    PokemonDetails()
}
