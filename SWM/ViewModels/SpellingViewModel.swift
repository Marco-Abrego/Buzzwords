//
//  SpellingViewModel.swift
//  SWM
//
//  Created by Marco Abrego on 8/30/25.
//

import Foundation
import SwiftUI

@MainActor
final class SpellingViewModel: ObservableObject {
    @Published var selectedCategory: Category?
    @Published private(set) var queue: [SpellingItem] = []
    @Published private(set) var current: SpellingItem?
    @Published var userInput: String = ""
    @Published private(set) var score: Int = 0
    @Published private(set) var total: Int = 0
    @Published var roundOver: Bool = false
    
    func start(category: Category) {
        selectedCategory = category
        queue = SpellingData.items(for: category).shuffled()
        total = queue.count
        score = 0
        roundOver = false
        next()
    }
    
    func check() {
        guard let current else { return }
        let guess = userInput.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if guess == current.word.lowercased() {
            score += 1
            next()
        } else {}
    }
    func skip() {
        next()
    }
    private func next() {
        userInput = ""
        current = queue.isEmpty ? nil : queue.removeFirst()
        if current == nil {
            roundOver = true
        }
    }
}
