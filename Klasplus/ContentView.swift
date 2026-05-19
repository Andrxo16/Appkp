import SwiftUI

struct ContentView: View {
    @State private var isLoading = true

    var body: some View {
        ZStack {
            WebView(url: Config.siteURL)
                .ignoresSafeArea()

            if isLoading {
                Color.white.ignoresSafeArea()
                VStack(spacing: 12) {
                    ProgressView()
                        .scaleEffect(1.4)
                    Text("Cargando Klasplus…")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                withAnimation { isLoading = false }
            }
        }
    }
}

#Preview {
    ContentView()
}
