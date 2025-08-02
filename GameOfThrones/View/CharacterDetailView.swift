//
//  CharacterDetailView.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//

import SwiftUI
import Kingfisher
import SwiftData

struct CharacterDetailView: View {
    @Bindable var character: CharacterModel
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let imageURLString = character.imageURL,
                   let url = URL(string: imageURLString) {
                    KFImage(url)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(12)
                } else {
                    Color.gray.frame(height: 200)
                }
                
                Text(character.actorName)
                    .font(.title)
                    .foregroundColor(.secondary)
                Spacer()
            }
            .padding()
        }
        .navigationBarBackButtonHidden()
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(character.characterName)
                    .font(.title)
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    toggleBookmark()
                } label: {
                    Image(systemName: character.isBookmarked ? "bookmark.fill" : "bookmark")
                        .foregroundColor(character.isBookmarked ? .blue : .gray)
                        .scaleEffect(character.isBookmarked ? 1.2 : 1.0)
                        .animation(.easeInOut, value: character.isBookmarked)
                }
            }
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                }
            }
        }
    }
    
    private func toggleBookmark() {
        character.isBookmarked.toggle()
        do {
            try modelContext.save()
            print("Bookmark status saved: \(character.isBookmarked)")
        } catch {
            print("Save failed: \(error.localizedDescription)")
        }
    }
}
