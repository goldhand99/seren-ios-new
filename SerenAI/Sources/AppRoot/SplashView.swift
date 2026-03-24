// SplashView.swift

import SwiftUI

struct SplashView: View {
    @State private var opacity: Double = 0
    @State private var scale: CGFloat = 0.8

    var body: some View {
        ZStack {
            SerenColors.background
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "brain.head.profile")
                    .font(.system(size: 64))
                    .foregroundColor(SerenColors.accent)

                Text("SerenAI")
                    .font(SerenFonts.title(36))
                    .foregroundColor(SerenColors.textPrimary)

                Text("Your mindful companion")
                    .font(SerenFonts.body())
                    .foregroundColor(SerenColors.textSecondary)
            }
            .scaleEffect(scale)
            .opacity(opacity)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                opacity = 1
                scale = 1
            }
        }
    }
}
