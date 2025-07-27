//
//  Item.swift
//  GameOfThrones
//
//  Created by Rafael Agayev on 27.07.25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
