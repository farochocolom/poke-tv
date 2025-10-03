//
//  PokemonDetailView.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import SwiftUI

struct PokemonDetailView: View {
    let pokemonId: Int
    @StateObject private var viewModel = PokemonDetailViewModel()
    @FocusState var selectedSection: Int?
        
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                if viewModel.isLoading {
                    VStack {
                        ProgressView("Loading...")
                            .font(.title2)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let errorMessage = viewModel.errorMessage {
                    VStack {
                        Text("Error")
                            .font(.title)
                            .foregroundColor(.red)
                        Text(errorMessage)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else if let pokemon = viewModel.pokemon {
                    // Header with image and basic info
                    HStack(alignment: .top, spacing: 40) {
                        AsyncImage(url: URL(string: pokemon.sprites.frontDefault ?? "")) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        } placeholder: {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .aspectRatio(1, contentMode: .fit)
                                .overlay {
                                    ProgressView()
                                }
                        }
                        .frame(width: 200, height: 200)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(pokemon.name.capitalized)
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                
                                Text("#\(String(format: "%03d", pokemon.id))")
                                    .font(.title2)
                                    .foregroundColor(.secondary)
                            }.focusable()
                            
                            // Types
                            HStack {
                                Text("Type:")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                ForEach(pokemon.types, id: \.slot) { typeSlot in
                                    Text(typeSlot.type.name.capitalized)
                                        .font(.body)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.blue.opacity(0.2))
                                        .cornerRadius(8)
                                }
                            }.focusable()
                            
                            // Physical characteristics
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("Height:")
                                        .fontWeight(.semibold)
                                    Text("\(Double(pokemon.height) / 10, specifier: "%.1f") m")
                                }
                                .font(.title3)
                                .focusable()
                                
                                HStack {
                                    Text("Weight:")
                                        .fontWeight(.semibold)
                                    Text("\(Double(pokemon.weight) / 10, specifier: "%.1f") kg")
                                }
                                .font(.title3)
                                .focusable()
                            }
                            
                        }
                    }
                    
                    Divider()
                    
                    // Stats
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Base Stats")
                            .font(.title2)
                            .fontWeight(.bold)
                            .focusable()
                        
                        ForEach(pokemon.stats, id: \.stat.name) { stat in
                            HStack {
                                Text(stat.stat.name.capitalized.replacingOccurrences(of: "-", with: " "))
                                    .frame(width: 150, alignment: .leading)
                                    .font(.body)
                                
                                Text("\(stat.baseStat)")
                                    .fontWeight(.semibold)
                                    .frame(width: 50, alignment: .trailing)
                                
                                ProgressView(value: Double(stat.baseStat), total: 255)
                                    .progressViewStyle(LinearProgressViewStyle(tint: .blue))
                                    .frame(maxWidth: .infinity)
                            }
                            .focusable()
                        }
                    }
                    
                    Divider()
                        .focusable()
                    
                    // Abilities
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Abilities")
                            .font(.title2)
                            .fontWeight(.bold)
                            .focusable()
                        
                        ForEach(pokemon.abilities, id: \.slot) { abilitySlot in
                            HStack {
                                Text(abilitySlot.ability.name.capitalized.replacingOccurrences(of: "-", with: " "))
                                    .font(.body)
                                
                                if abilitySlot.isHidden {
                                    Text("(Hidden)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .focusable()
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Details")
        .background(Color.gray)
        .onAppear {
            Task {
                await viewModel.asyncLoadPokemon(id: pokemonId)
            }
        }
    }
}

#Preview {
    PokemonDetailView(pokemonId: 703)
}
