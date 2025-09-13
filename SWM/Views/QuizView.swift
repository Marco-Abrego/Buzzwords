//
//  QuizView.swift
//  SWM
//
//  Created by Marco Abrego on 9/5/25.
//
import SwiftUI

struct QuizView: View {
    @ObservedObject var vm: SpellingViewModel
    @FocusState private var focused: Bool

    var body: some View {
        Group {
            if vm.roundOver {
                VStack(spacing: 16) {
                    Text("Great job! 🎉")
                        .font(.largeTitle).bold()
                    Text("Score: \(vm.score) / \(vm.total)")
                        .font(.title2)
                    if let cat = vm.selectedCategory {
                        Button("Play \(cat.rawValue) again") {
                            vm.start(category: cat)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            } else if let item = vm.current {
                VStack(spacing: 20) {
                    // Add images with these names to Assets.xcassets
                    Image(item.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 220)
                        .accessibilityLabel(Text(item.word))

                    Text(underscores(for: item.word))
                        .font(.title)
                        .monospaced()
                        .accessibilityHidden(true)

                    TextField("Type the word", text: $vm.userInput)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                        .textFieldStyle(.roundedBorder)
                        .font(.title2)
                        .focused($focused)
                        .onAppear { focused = true }

                    HStack {
                        Button("Check") { vm.check() }
                            .buttonStyle(.borderedProminent)

                        Button("Skip") { vm.skip() }
                            .buttonStyle(.bordered)
                    }
                }
                .padding()
                .navigationTitle(vm.selectedCategory?.rawValue ?? "Quiz")
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Score \(vm.score)/\(vm.total)")
                            .font(.headline)
                    }
                }
            } else {
                ProgressView()
            }
        }
    }

    private func underscores(for word: String) -> String {
        word.map { _ in "_" }.joined(separator: " ")
    }
}
