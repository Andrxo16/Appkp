import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var opacity: Double = 0
    @State private var scale: CGFloat = 0.85

    var body: some View {
        if isActive {
            ContentView()
        } else {
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: [Color("BrandPrimary"), Color("BrandSecondary")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 28) {
                    // ── Logo placeholder ──────────────────────────────
                    // Replace the Image below with your actual logo asset.
                    // The image must be added to Assets.xcassets → Logo.imageset
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.15))
                            .frame(width: 140, height: 140)

                        if let _ = UIImage(named: "Logo") {
                            Image("Logo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 110, height: 110)
                                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                        } else {
                            // Shown until a real logo is added
                            Image(systemName: "play.rectangle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 64, height: 64)
                                .foregroundColor(.white)
                        }
                    }

                    // ── App name ──────────────────────────────────────
                    Text("Klasplus")
                        .font(.system(size: 42, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(1.5)
                }
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                        opacity = 1
                        scale = 1
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            isActive = true
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
