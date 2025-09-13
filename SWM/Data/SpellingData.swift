//
//  SpellingData.swift
//  SWM
//
//  Created by Marco Abrego on 8/30/25.
//

import Foundation

enum SpellingData {
    static let all: [SpellingItem] = [
        .init(category: .animals, word: "cat", imageName: "cat"),
        .init(category: .animals, word: "dog", imageName: "dog"),
        .init(category: .animals, word: "pig", imageName: "pig"),
        .init(category: .animals, word: "cow", imageName: "cow"),
        .init(category: .animals, word: "fox", imageName: "fox"),
        .init(category: .animals, word: "bee", imageName: "bee"),
        
        
        .init(category: .food, word: "pie", imageName: "pie"),
        .init(category: .food, word: "ham", imageName: "ham"),
        .init(category: .food, word: "jam", imageName: "jam"),
        .init(category: .food, word: "ice", imageName: "ice"),
        .init(category: .food, word: "egg", imageName: "egg"),
        .init(category: .food, word: "nut", imageName: "nut"),
        
        
        .init(category: .nature, word: "log", imageName: "log"),
        .init(category: .nature, word: "sun", imageName: "sun"),
        .init(category: .nature, word: "mud", imageName: "mud"),
        .init(category: .nature, word: "oak", imageName: "oak"),
        .init(category: .nature, word: "bug", imageName: "bug"),
        .init(category: .nature, word: "web", imageName: "web"),
        
        
        .init(category: .go, word: "car", imageName: "car"),
        .init(category: .go, word: "van", imageName: "van"),
        .init(category: .go, word: "bus", imageName: "bus"),
        .init(category: .go, word: "jet", imageName: "jet"),
        .init(category: .go, word: "cab", imageName: "cab"),
        .init(category: .go, word: "sub", imageName: "sub"),
    ]
    
    static func items(for category: Category) -> [SpellingItem] {
        all.filter { $0.category == category }
    }
}
