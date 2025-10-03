//
//  PokemonDetailViewModel.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import SwiftUI
import Combine

@MainActor
class PokemonDetailViewModel: ObservableObject {
    @Published var pokemon: Pokemon?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let pokemonService: PokemonService
    private var cancellables = Set<AnyCancellable>()
    
    init(pokemonService: PokemonService = PokeService()) {
        self.pokemonService = pokemonService
    }
    
    // Using Combine
    func loadPokemon(id: Int) {
        isLoading = true
        errorMessage = nil
        pokemon = nil
        
        pokemonService.fetchPokemon(id: id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] pokemon in
                    self?.pokemon = pokemon
                }
            )
            .store(in: &cancellables)
    }
    
    // Using Async/Await
    func asyncLoadPokemon(id: Int) async {
        isLoading = true
        errorMessage = nil
        pokemon = nil
        
        do {
            pokemon = try await pokemonService.fetchPokemonAsync(id: id)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
