// FeelingsEntryRow.swift

import SwiftUI

struct FeelingsEntryRow: View {
    let entry: FeelingEntry

    var body: some View {
        HStack(spacing: 14) {
            Text(entry.emotion.emoji)
                .font(.system(size: 32))
                .frame(width: 48, height: 48)
                .background(SerenColors.surface)
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.emotion.label)
                    .font(SerenFonts.body())
                    .foregroundColor(SerenColors.textPrimary)

                if !entry.note.isEmpty {
                    Text(entry.note)
                        .font(SerenFonts.caption())
                        .foregroundColor(SerenColors.textSecondary)
                        .lineLimit(2)
                }
            }

            Spacer()

            Text(entry.relativeDateString)
                .font(SerenFonts.caption(11))
                .foregroundColor(SerenColors.textSecondary)
        }
        .padding(14)
        .background(SerenColors.cardBackground)
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(SerenColors.cardBorder, lineWidth: 1)
        )
    }
}
