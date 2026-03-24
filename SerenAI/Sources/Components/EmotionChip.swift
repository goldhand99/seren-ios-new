// EmotionChip.swift

import SwiftUI

struct EmotionChip: View {
    let emotion: Emotion
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Text(emotion.emoji)
                    .font(.system(size: 28))

                Text(emotion.label)
                    .font(SerenFonts.caption(11))
                    .foregroundColor(isSelected ? SerenColors.textPrimary : SerenColors.textSecondary)
            }
            .frame(width: 72, height: 72)
            .background(isSelected ? SerenColors.accent.opacity(0.3) : SerenColors.cardBackground)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isSelected ? SerenColors.accent : SerenColors.cardBorder,
                        lineWidth: isSelected ? 2 : 1
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
