import SwiftUI

struct ContentView: View {
    private let obsidianBg = Color(red: 11.0 / 255.0, green: 12.0 / 255.0, blue: 16.0 / 255.0)

    var body: some View {
        ZStack {
            obsidianBg
                .ignoresSafeArea()
            FretboardWebView()
                .ignoresSafeArea()
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
