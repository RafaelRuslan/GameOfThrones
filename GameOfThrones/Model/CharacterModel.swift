//
//  CharacterModel.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//

import SwiftData


@Model
class CharacterModel{
    @Attribute(.unique) var id: Int
    var actorName: String
    var characterName: String
    var imageURL: String?
    var isBookmarked: Bool = false

    init(id: Int, actorName: String, characterName: String, imageURL: String?, isBookmarked: Bool) {
        self.id = id
        self.actorName = actorName
        self.characterName = characterName
        self.imageURL = imageURL
        self.isBookmarked = isBookmarked
    }
}
