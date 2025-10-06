//
//  PokemonCardView.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import UIKit
import SwiftUI

struct PokemonCardView: View {
    let pokemon: PokemonListItem
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(pokemon.pokemonId).png")) { image in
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
            .frame(width: 120, height: 120)
            
            Text(pokemon.name.capitalized)
                .font(.title3)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
            
            Text("#\(String(format: "%03d", pokemon.pokemonId))")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(UIColor.lightGray))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}

#Preview {
    PokemonCardView(pokemon: PokemonListItem(name: "squirtle", url: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png"))
}
