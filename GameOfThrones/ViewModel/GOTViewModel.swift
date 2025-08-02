//
//  GOTViewModel.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//

import Foundation
import SwiftData
import Alamofire

@Observable
class GOTViewModel: ObservableObject {

    func fetchCharacters(modelContext: ModelContext) {
        let url = "https://api.tvmaze.com/shows/81/cast"

        AF.request(url).responseDecodable(of: [CastResponse].self) { response in
                switch response.result {
                case .success(let data):
                    DispatchQueue.main.async {
                        for item in data {
                            _ = #Predicate<CharacterModel> { $0.id == item.person.id }
                            _ = NSPredicate(format: "id == %d", item.person.id)
                            let character = CharacterModel(
                                id: item.person.id,
                                actorName: item.person.name,
                                characterName: item.character.name,
                                imageURL: item.person.image?.medium, isBookmarked: false
                            )
                            modelContext.insert(character)
                            do {
                                try modelContext.save()
                            } catch {
                                print("Failed saving characters: \(error)")
                            }
                        }
                    }
                case .failure(let error):
                    print("Fetch error: \(error)")
                }
            }
    }
}

