//
//  CharacterListView.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//


import SwiftUI
import SwiftData
import Kingfisher

struct CharacterListView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var viewModel = GOTViewModel()
    @Query private var characters: [CharacterModel]
    
    var body: some View {
        NavigationView {
            List(characters, id: \.id) { character in
                NavigationLink {
                    CharacterDetailView(character: character)
                } label: {
                    HStack {
                        KFImage(URL(string: character.imageURL ?? ""))
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 130, height: 120)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        VStack(alignment: .leading) {
                            Text(character.characterName)
                                .font(.headline)
                            Text(character.actorName)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .clipShape(Rectangle())
            .onAppear {
                if characters.isEmpty {
                    viewModel.fetchCharacters(modelContext: modelContext)
                }
            }
        }
    }
}

#Preview {
    CharacterListView()
        .modelContainer(for: CharacterModel.self, inMemory: true)
}
