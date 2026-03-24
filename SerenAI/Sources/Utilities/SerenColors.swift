// SerenColors.swift

import SwiftUI

enum SerenColors {
    static let background = Color(hex: "0D0D1A")
    static let accent = Color(hex: "7C6FCD")
    static let accentLight = Color(hex: "9B8FE0")
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "8B8BA7")
    static let cardBackground = Color(hex: "1A1A2E")
    static let cardBorder = Color(hex: "2A2A40")
    static let positive = Color(hex: "6BCB77")
    static let negative = Color(hex: "C77DBA")
    static let surface = Color(hex: "15152A")
    static let divider = Color(hex: "2A2A40")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = ((int >> 24) & 0xFF, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
