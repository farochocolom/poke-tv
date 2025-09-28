//
//  Pokemon.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import Foundation

struct Pokemon: Codable, Identifiable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let baseExperience: Int?
    let sprites: PokeSprites
    let types: [PokemonTypeSlot]
    let stats: [PokemonStat]
    let abilities: [PokemonAbilitySlot]
    
    enum CodingKeys: String, CodingKey {
        case id, name, height, weight, sprites, types, stats, abilities
        case baseExperience = "base_experience"
    }
}

struct PokeSprites: Codable {
    let frontDefault: String?
    let frontShiny: String?
    let backDefault: String?
    let backShiny: String?
    
    enum CodingKeys: String, CodingKey {
        case frontDefault = "front_default"
        case frontShiny = "front_shiny"
        case backDefault = "back_default"
        case backShiny = "back_shiny"
    }
}


struct PokemonTypeSlot: Codable {
    let slot: Int
    let type: PokemonType
}

struct PokemonType: Codable {
    let name: String
    let url: String
}

struct PokemonStat: Codable {
    let baseStat: Int
    let effort: Int
    let stat: PokemonStatInfo
    
    enum CodingKeys: String, CodingKey {
        case baseStat = "base_stat"
        case effort, stat
    }
}

struct PokemonStatInfo: Codable {
    let name: String
    let url: String
}

struct PokemonAbilitySlot: Codable {
    let isHidden: Bool
    let slot: Int
    let ability: PokemonAbility
    
    enum CodingKeys: String, CodingKey {
        case isHidden = "is_hidden"
        case slot, ability
    }
}

struct PokemonAbility: Codable {
    let name: String
    let url: String
}
