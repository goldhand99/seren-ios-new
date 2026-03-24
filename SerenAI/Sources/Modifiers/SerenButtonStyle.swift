// SerenButtonStyle.swift

import SwiftUI

struct SerenPrimaryButtonStyle: ButtonStyle {
    var isEnabled: Bool = true

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(SerenFonts.button())
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                isEnabled
                    ? SerenColors.accent.opacity(configuration.isPressed ? 0.8 : 1)
                    : SerenColors.accent.opacity(0.3)
            )
            .cornerRadius(14)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct SerenSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(SerenFonts.button())
            .foregroundColor(SerenColors.accent)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(SerenColors.accent.opacity(configuration.isPressed ? 0.15 : 0.1))
            .cornerRadius(14)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(SerenColors.accent.opacity(0.3), lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}
