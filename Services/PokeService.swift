//
//  PokeService.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import Foundation
import Combine

protocol PokemonService {
    func fetchPokemonList(limit: Int, offset: Int) -> AnyPublisher<PokemonListResponse, NetworkError>
    func fetchPokemon(id: Int) -> AnyPublisher<Pokemon, NetworkError>
    func fetchPokemonAsync(id: Int) async throws -> Pokemon
    func fetchPokemonListAsync(limit: Int, offset: Int) async throws -> PokemonListResponse
}

class PokeService: PokemonService {
    private let session = URLSession.shared
    private let baseURL = "https://pokeapi.co/api/v2"
    
    // MARK: - Combine Implementation
    func fetchPokemonList(limit: Int = Constants.fetchLimit, offset: Int = 0) -> AnyPublisher<PokemonListResponse, NetworkError> {
        guard let url = URL(string: "\(Constants.baseURL)/pokemon?limit=\(limit)&offset=\(offset)") else {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: PokemonListResponse.self, decoder: JSONDecoder())
            .mapError { error in
                return NetworkError.parseError(error)
            }
            .eraseToAnyPublisher()
    }
    
    func fetchPokemon(id: Int) -> AnyPublisher<Pokemon, NetworkError> {
        guard let url = URL(string: "\(baseURL)/pokemon/\(id)") else {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: Pokemon.self, decoder: JSONDecoder())
            .mapError { error in
                return NetworkError.parseError(error)
            }
            .eraseToAnyPublisher()
    }
    
    // MARK: - Async/Await Implementation
    func fetchPokemonListAsync(limit: Int = Constants.fetchLimit, offset: Int = 0) async throws -> PokemonListResponse {
        guard let url = URL(string: "\(baseURL)/pokemon?limit=\(limit)&offset=\(offset)") else {
            throw NetworkError.invalidURL
        }
        
        do {
            let (data, _) = try await session.data(from: url)
            return try JSONDecoder().decode(PokemonListResponse.self, from: data)
        } catch {
            throw NetworkError.parseError(error)
        }
    }
    
    func fetchPokemonAsync(id: Int) async throws -> Pokemon {
        guard let url = URL(string: "\(baseURL)/pokemon/\(id)") else {
            throw NetworkError.invalidURL
        }
        
        do {
            let (data, _) = try await session.data(from: url)
            return try JSONDecoder().decode(Pokemon.self, from: data)
        } catch {
            throw NetworkError.parseError(error)
        }
    }
}
