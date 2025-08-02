//
//  GameOfThronesApp.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//

import SwiftUI
import SwiftData

@main
struct GameOfThronesApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            CharacterModel.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            CharacterListView()
        }
        .modelContainer(sharedModelContainer)
    }
}
