//
//  CategoryDetailView.swift
//  SWM
//
//  Created by Marco Abrego on 9/5/25.
//

import SwiftUI

// A temporary view just to show something when a category is tapped
struct CategoryDetailView: View {
    let category: Category

    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ZStack {
            Color.blue.ignoresSafeArea()
            VStack(spacing: 20) {
                Image(category.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 150)
                Text("Welcome to \(category.rawValue)!")
                    .font(.largeTitle).bold()
                    .foregroundColor(.white)
                NavigationLink(destination: SpellingView(category: category)) {
                    Text("Start Spelling")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 220, height: 60)
                        .background(Color.green)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.black, lineWidth: 3))
                        .shadow(radius: 5)
                }
                Button {
                     dismiss()   // 👈 Go back to ContentView
                 } label: {
                     Text("Back")
                         .font(.system(size: 28, weight: .bold))
                         .foregroundColor(.white)
                         .frame(width: 220, height: 60)
                         .background(Color.red)
                         .clipShape(RoundedRectangle(cornerRadius: 20))
                         .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.black, lineWidth: 3))
                         .shadow(radius: 5)
                 }
                 .padding(.top, 40)
            }
            
        }
    }
}
#Preview {
    CategoryDetailView(category: .animals)
}
