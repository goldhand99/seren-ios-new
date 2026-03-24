// AddFeelingView.swift

import SwiftUI

struct AddFeelingView: View {
    let onSave: (FeelingEntry) -> Void
    let onCancel: () -> Void

    @State private var selectedEmotion: Emotion?
    @State private var note: String = ""
    @FocusState private var isNoteFocused: Bool

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 4)

    var canSave: Bool {
        selectedEmotion != nil
    }

    var body: some View {
        ZStack {
            SerenColors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text("How are you feeling?")
                        .font(SerenFonts.heading())
                        .foregroundColor(SerenColors.textPrimary)

                    emotionGrid

                    noteSection

                    saveButton
                }
                .padding(20)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationTitle("Log Feeling")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    onCancel()
                }
                .foregroundColor(SerenColors.accent)
            }
        }
    }

    private var emotionGrid: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(Emotion.allCases) { emotion in
                EmotionChip(
                    emotion: emotion,
                    isSelected: selectedEmotion == emotion
                ) {
                    HapticService.selection()
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedEmotion = emotion
                    }
                }
            }
        }
    }

    private var noteSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Add a note (optional)")
                .font(SerenFonts.caption())
                .foregroundColor(SerenColors.textSecondary)

            TextEditor(text: $note)
                .font(SerenFonts.body())
                .foregroundColor(SerenColors.textPrimary)
                .scrollContentBackground(.hidden)
                .focused($isNoteFocused)
                .frame(minHeight: 80, maxHeight: 120)
                .padding(12)
                .background(SerenColors.cardBackground)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            isNoteFocused ? SerenColors.accent.opacity(0.5) : SerenColors.cardBorder,
                            lineWidth: 1
                        )
                )
                .overlay(alignment: .topLeading) {
                    if note.isEmpty {
                        Text("What's going on?")
                            .font(SerenFonts.body())
                            .foregroundColor(SerenColors.textSecondary.opacity(0.5))
                            .padding(.horizontal, 17)
                            .padding(.vertical, 20)
                            .allowsHitTesting(false)
                    }
                }
        }
    }

    private var saveButton: some View {
        Button("Save") {
            guard let emotion = selectedEmotion else { return }
            HapticService.success()
            let entry = FeelingEntry(
                emotion: emotion,
                note: note.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            onSave(entry)
        }
        .buttonStyle(SerenPrimaryButtonStyle(isEnabled: canSave))
        .disabled(!canSave)
    }
}
