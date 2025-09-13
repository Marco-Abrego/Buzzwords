import SwiftUI

struct CategoryGridView: View {
    let onSelect: (Category) -> Void
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(Category.allCases, id: \.self) { cat in
                Button { onSelect(cat) } label: {
                    ZStack(alignment: .bottomLeading) {
                        // Category image
                        Image(cat.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity, minHeight: 140, maxHeight: 160)
                            .clipped()
                            .accessibilityHidden(true) // We'll read the text label instead

                        // Readable label overlay
                        LinearGradient(
                            colors: [.black.opacity(0.0), .black.opacity(0.55)],
                            startPoint: .top, endPoint: .bottom
                        )
                        .frame(height: 56)
                        .frame(maxWidth: .infinity, alignment: .bottom)
                        .overlay(
                            Text(cat.rawValue)
                                .font(.headline.weight(.semibold))
                                .foregroundStyle(.white)
                                .padding(12),
                            alignment: .bottomLeading
                        )
                    }
                    .frame(maxWidth: .infinity, minHeight: 140, maxHeight: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .shadow(radius: 2, y: 1)
                    .accessibilityLabel(cat.rawValue)
                }
            }
        }
        .padding(16)
    }
}


// MARK: - Previews (closure version)
#Preview("Grid – onSelect") {
    NavigationStack {
        CategoryGridView { cat in
            print("Tapped:", cat)   // or start the round, etc.
        }
        .navigationDestination(for: Category.self) { cat in
            Text(cat.rawValue)
                .font(.largeTitle.bold())
                .padding()
        }
    }
    .frame(width: 390, height: 700)
}
