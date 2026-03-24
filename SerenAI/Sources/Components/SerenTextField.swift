// SerenTextField.swift

import SwiftUI

struct SerenTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false

    var body: some View {
        Group {
            if isSecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
            }
        }
        .font(SerenFonts.body())
        .foregroundColor(SerenColors.textPrimary)
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(SerenColors.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(SerenColors.cardBorder, lineWidth: 1)
        )
    }
}
