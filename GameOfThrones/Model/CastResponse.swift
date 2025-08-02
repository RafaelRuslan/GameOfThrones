//
//  CastResponse.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//

import Foundation

struct CastResponse: Codable {
    let person: Person
    let character: CharacterInfo
    let smth: Int = 10
}

struct Person: Codable {
    let id: Int
    let name: String
    let image: PersonImage?
}

struct PersonImage: Codable {
    let medium: String
    let original: String
}

struct CharacterInfo: Codable {
    let name: String
}
