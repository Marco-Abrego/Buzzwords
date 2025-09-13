import SwiftUI

/// Splash screen design with individually animated elements
struct TitleView: View {
    // Animation states for each element
    @State private var showText = false
    @State private var showBee = false
    @State private var showABC = false
    @State private var showGrass = false

    var body: some View {
        ZStack {
            Color.blue
                .ignoresSafeArea()
            // BUZZWORDS text
            Text("BUZZWORDS")
                .font(.system(size: 60, weight: .bold))
                .foregroundColor(.yellow)
                .offset(y: showText ? -300 : -400)
                .opacity(showText ? 1 : 0)
                .shadow(radius: 10)
                .animation(.easeOut(duration: 0.6), value: showText)
            // Bee image
            Image("Reading Bee")
                .resizable()
                .frame(width: 300, height: 300)
                .offset(y: showBee ? -50 : -200)
                .opacity(showBee ? 1 : 0)
                .animation(.easeOut(duration: 0.6).delay(0.3), value: showBee)

            // ABC image
            Image("ABC")
                .resizable()
                .frame(width: 350, height: 150)
                .offset(y: showABC ? 200 : 400)
                .opacity(showABC ? 1 : 0)
                .animation(.easeOut(duration: 0.6).delay(0.6), value: showABC)

            // Grass image
            Image("grass")
                .resizable()
                .frame(width: 500, height: 100)
                .offset(y: showGrass ? 380 : 600)
                .opacity(showGrass ? 1 : 0)
                .animation(.easeOut(duration: 0.6).delay(0.9), value: showGrass)
        }
        .onAppear {
            // Trigger the staggered animations
            showText = true
            showBee = true
            showABC = true
            showGrass = true
        }
    }
}
/// SplashView that handles timer + transition to ContentView
struct SplashView: View {
    @State private var showSplash = true

    var body: some View {
        ZStack {
            if showSplash {
                TitleView()
                    .transition(.opacity)
            } else {
                ContentView()
                    .transition(.opacity)
            }
        }
        .task {
            // Wait 2.5 seconds asynchronously
            try? await Task.sleep(nanoseconds: 2_500_000_000)

            // Animate fade to ContentView
            withAnimation(.easeInOut(duration: 0.5)) {
                showSplash = false
            }
        }
    }
}
#Preview {
    SplashView()
}
