import SwiftUI
import PokemonAPI

struct ContentView: View {
    @State private var pokemonList: [PKMPokemon] = []
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            List(pokemonList, id: \.id) { pokemon in
                HStack {
                    Text(pokemon.name?.capitalized ?? "Desconhecido")
                    Spacer()
                    if let url = pokemon.sprites?.frontDefault {
                        AsyncImage(url: URL(string: url)) { image in
                            image.resizable().scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 50, height: 50)
                    }
                }
            }
            .navigationTitle("Pokémons")
        }
        .onAppear {
            fetchPokemonList()
        }
    }

    func fetchPokemonList() {
        guard !isLoading else { return }
        isLoading = true

        Task {
            do {
                let page = try await PokemonAPI().pokemonService.fetchPokemonList()
                let items = page.results ?? []

                var fetchedPokemons: [PKMPokemon] = []

                for item in items {
                    if let name = item.name {
                        let pokemon = try await PokemonAPI().pokemonService.fetchPokemon(name)
                        fetchedPokemons.append(pokemon)
                    }
                }

                self.pokemonList = fetchedPokemons
            } catch {
                print("Erro ao buscar Pokémon:", error.localizedDescription)
            }

            isLoading = false
        }
    }
}

#Preview {
    ContentView()
}
