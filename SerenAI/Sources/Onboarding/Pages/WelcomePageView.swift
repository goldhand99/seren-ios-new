// WelcomePageView.swift

import SwiftUI

struct WelcomePageView: View {
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "sparkles")
                .font(.system(size: 56))
                .foregroundColor(SerenColors.accent)

            Text("Welcome to SerenAI")
                .font(SerenFonts.title())
                .foregroundColor(SerenColors.textPrimary)
                .multilineTextAlignment(.center)

            Text("Your personal space for journaling\nand emotional awareness.")
                .font(SerenFonts.body())
                .foregroundColor(SerenColors.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)

            Button("Continue") {
                HapticService.light()
                onContinue()
            }
            .buttonStyle(SerenPrimaryButtonStyle())
            .padding(.horizontal, 40)
            .padding(.top, 16)
        }
        .padding(.horizontal, 32)
    }
}
