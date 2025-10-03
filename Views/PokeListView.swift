//
//  PokeListView.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import SwiftUI

struct PokeListView: View {
    @StateObject private var viewModel = PokemonListViewModel()
    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView("Loading Pokémon...")
                    .font(.title2)
            } else if let errorMessage = viewModel.errorMessage {
                VStack {
                    Text("Error")
                        .font(.title)
                        .foregroundColor(.red)
                    Text(errorMessage)
                        .font(.body)
                        .multilineTextAlignment(.center)
                    Button("Retry") {
                        Task {
                            await viewModel.loadPokemonWithAsyncAwait()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            } else {
                ScrollView {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 20), count: 4), spacing: 30) {
                        ForEach(viewModel.pokemonList) { pokemon in
                            // Show Detail view
                            NavigationLink(destination: PokemonDetailView(pokemonId: pokemon.pokemonId)) {
                                PokemonCardView(pokemon: pokemon)
                            }
                            .buttonStyle(.card)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Pokédex")
        .onAppear {
            Task {
                await viewModel.loadPokemonWithAsyncAwait()
            }
        }
    }
}

#Preview {
    PokeListView()
}
