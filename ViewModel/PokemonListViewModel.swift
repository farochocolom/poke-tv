//
//  File.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import SwiftUI
import Combine

@MainActor
class PokemonListViewModel: ObservableObject {
    @Published var pokemonList: [PokemonListItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let pokemonService: PokemonService
    private var cancellables = Set<AnyCancellable>()
    
    init(service: PokemonService = PokeService()) {
        pokemonService = service
    }
    
    // Using Combine
    func loadPokemonWithCombine() {
        isLoading = true
        errorMessage = nil
        
        pokemonService.fetchPokemonList(limit: Constants.fetchLimit, offset: 0)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] response in
                    self?.pokemonList = response.results
                }
            )
            .store(in: &cancellables)
    }
    
    // Using Async/Await
    func loadPokemonWithAsyncAwait() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let response = try await pokemonService.fetchPokemonListAsync(limit: Constants.fetchLimit, offset: 0)
            pokemonList = response.results
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
