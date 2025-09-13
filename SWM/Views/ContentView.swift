//
//  ContentView.swift
//  SWM
//
//  Created by Marco Abrego on 9/5/25.
//
import SwiftUI

struct ContentView: View {
    @State private var path: [Category] = []

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color(.blue)
                    .ignoresSafeArea()

                VStack(spacing: 24) {
                    Text("BUZZWORDS")
                        .font(.system(size: 50, weight: .bold))
                        .foregroundColor(.yellow)
                        .padding(.top, 40)

                    Text("Pick One")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(.white)

                    // Loop over categories
                    ForEach(Category.allCases) { cat in
                        Button {
                            path.append(cat)
                        } label: {
                            HStack {
                                Image(cat.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 80, height: 80)
                                    .padding(.leading)

                                Spacer()

                                Text(cat.rawValue)
                                    .font(.system(size: 40, weight: .bold))
                                    .foregroundColor(.black)

                                Spacer()
                            }
                            .frame(height: 100)
                            .background(Color.yellow)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.black, lineWidth: 3))
                            .shadow(radius: 5)
                        }
                    }

                    Spacer()

                 
                }
                .padding()
            }
            .navigationDestination(for: Category.self) { cat in
                // Placeholder screen for now
                CategoryDetailView(category: cat)
            }
        }
    }
}



#Preview {
    ContentView()
}
