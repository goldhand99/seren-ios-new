// JournalResultView.swift

import SwiftUI

struct JournalResultView: View {
    let analysis: JournalAnalysis

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Analysis")
                .font(SerenFonts.heading())
                .foregroundColor(SerenColors.textPrimary)

            if !analysis.positive.isEmpty {
                emotionSection(
                    title: "Positive Emotions",
                    icon: "sun.max.fill",
                    color: SerenColors.positive,
                    items: analysis.positive
                )
            }

            if !analysis.negative.isEmpty {
                emotionSection(
                    title: "Negative Emotions",
                    icon: "cloud.rain.fill",
                    color: SerenColors.negative,
                    items: analysis.negative
                )
            }

            if !analysis.patterns.isEmpty {
                patternsSection
            }
        }
        .padding(20)
        .background(SerenColors.cardBackground)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(SerenColors.cardBorder, lineWidth: 1)
        )
    }

    private func emotionSection(
        title: String,
        icon: String,
        color: Color,
        items: [String]
    ) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundColor(color)
                Text(title)
                    .font(SerenFonts.body())
                    .foregroundColor(SerenColors.textPrimary)
            }

            FlowLayout(spacing: 8) {
                ForEach(items, id: \.self) { item in
                    Text(item)
                        .font(SerenFonts.caption())
                        .foregroundColor(color)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(color.opacity(0.15))
                        .cornerRadius(20)
                }
            }
        }
    }

    private var patternsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "text.magnifyingglass")
                    .foregroundColor(SerenColors.accent)
                Text("Key Phrases")
                    .font(SerenFonts.body())
                    .foregroundColor(SerenColors.textPrimary)
            }

            ForEach(analysis.patterns) { pattern in
                VStack(alignment: .leading, spacing: 4) {
                    Text("\"\(pattern.phrase)\"")
                        .font(SerenFonts.body())
                        .foregroundColor(SerenColors.accentLight)
                        .italic()

                    Text(pattern.explanation)
                        .font(SerenFonts.caption())
                        .foregroundColor(SerenColors.textSecondary)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(SerenColors.surface)
                .cornerRadius(10)
            }
        }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                proposal: .unspecified
            )
        }
    }

    private func computeLayout(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var lineHeight: CGFloat = 0
        var totalHeight: CGFloat = 0
        var totalWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)

            if currentX + size.width > maxWidth, currentX > 0 {
                currentX = 0
                currentY += lineHeight + spacing
                lineHeight = 0
            }

            positions.append(CGPoint(x: currentX, y: currentY))
            lineHeight = max(lineHeight, size.height)
            currentX += size.width + spacing
            totalWidth = max(totalWidth, currentX - spacing)
            totalHeight = currentY + lineHeight
        }

        return (CGSize(width: totalWidth, height: totalHeight), positions)
    }
}
