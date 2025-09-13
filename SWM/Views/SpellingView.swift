import SwiftUI

struct SpellingView: View {
    let category: Category

    @State private var currentWord: String = ""
    @State private var userInput: String = ""
    @State private var feedback: String?
    @State private var isSpinning = true
    @FocusState private var focused: Bool
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.blue.ignoresSafeArea()

            VStack(spacing: 30) {
                Text("Spell It!")
                    .font(.largeTitle).bold()
                    .foregroundColor(.yellow)

                Text("Category: \(category.rawValue)")
                    .font(.title2)
                    .foregroundColor(.white)

                if !currentWord.isEmpty {
                    Image(currentWord) // assumes asset name = word
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 150)
                        .rotationEffect(isSpinning ? .degrees(15) : .degrees(0))
                        .animation(isSpinning ? .easeInOut(duration: 0.15).repeatForever(autoreverses: true) : .default, value: isSpinning)

                    Text(currentWord.map { _ in "_" }.joined(separator: " "))
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                    Text("3 Letters")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(.white)
                }

                TextField("Type the word here", text: $userInput)
                    .focused($focused)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .padding()
                    .font(.title)
                    .multilineTextAlignment(.center)
                    .background(Color.white.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal, 40)

                if let feedback = feedback {
                    Text(feedback)
                        .font(.title2)
                        .foregroundColor(.yellow)
                }

                HStack(spacing: 16) {
                    Button("Check") {
                        let guess = userInput.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                        feedback = (guess == currentWord.lowercased()) ? "✅ Correct!" : "❌ Try again"
                    }
                    .buttonStyle(OutlinedButtonStyle(background: .green, foreground: .white))

                    Button("New Word") {
                        spinRoulette()
                    }
                    .buttonStyle(OutlinedButtonStyle(background: .yellow, foreground: .white))

                    Button("Back") {
                        dismiss()
                    }
                    .buttonStyle(OutlinedButtonStyle(background: .red, foreground: .white))
                }
                Spacer()
            }
            .padding()
        }
        .onAppear {
            spinRoulette()
            focused = true
        }
    }

    // 🔹 Spin through a few words before stopping on a random one
    private func spinRoulette() {
        feedback = nil
        userInput = ""
        isSpinning = true

        let finalWord = category.words.randomElement() ?? ""
        var spins = 10

        Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { timer in
            currentWord = category.words.randomElement() ?? ""
            spins -= 1

            if spins <= 0 {
                timer.invalidate()
                // ✅ Stop spinning and lock on the chosen word
                withAnimation {
                    isSpinning = false
                }
                currentWord = finalWord
            }
        }
    }

}
struct OutlinedButtonStyle: ButtonStyle {
    var background: Color
    var foreground: Color
    var border: Color = .black

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 22, weight: .bold))
            .foregroundColor(foreground)
            .frame(width: 120, height: 50)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(border, lineWidth: 3)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .shadow(radius: 4, y: 2)
    }
}
