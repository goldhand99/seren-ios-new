// NamePageView.swift

import SwiftUI

struct NamePageView: View {
    @Binding var name: String
    let canProceed: Bool
    let onContinue: () -> Void

    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "person.circle")
                .font(.system(size: 56))
                .foregroundColor(SerenColors.accent)

            Text("What's your name?")
                .font(SerenFonts.title())
                .foregroundColor(SerenColors.textPrimary)

            Text("We'll use this to personalize your experience.")
                .font(SerenFonts.body())
                .foregroundColor(SerenColors.textSecondary)
                .multilineTextAlignment(.center)

            SerenTextField(placeholder: "Your name", text: $name)
                .focused($isFocused)
                .submitLabel(.continue)
                .onSubmit {
                    if canProceed { onContinue() }
                }
                .padding(.horizontal, 8)

            Button("Continue") {
                HapticService.light()
                onContinue()
            }
            .buttonStyle(SerenPrimaryButtonStyle(isEnabled: canProceed))
            .disabled(!canProceed)
            .padding(.horizontal, 40)
        }
        .padding(.horizontal, 32)
        .onAppear {
            isFocused = true
        }
    }
}
