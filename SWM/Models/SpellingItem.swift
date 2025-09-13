//
//  SpellingItem.swift
//  SWM
//
//  Created by Marco Abrego on 8/30/25.
//

import Foundation

struct SpellingItem: Identifiable, Codable, Hashable {
    let id: UUID = UUID()
    let category: Category
    let word: String
    let imageName: String
}
