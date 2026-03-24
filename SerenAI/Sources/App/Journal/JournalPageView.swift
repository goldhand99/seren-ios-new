// JournalPageView.swift

import SwiftUI

struct JournalPageView: View {
    @ObservedObject var coordinator: JournalCoordinator
    @StateObject private var viewModel = JournalViewModel()
    @FocusState private var isEditorFocused: Bool

    var body: some View {
        ZStack(alignment: .top) {
            SerenColors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    editorCard
                    analyzeButton

                    if let analysis = viewModel.analysis {
                        JournalResultView(analysis: analysis)
                            .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }
                }
                .padding(20)
            }
            .scrollDismissesKeyboard(.interactively)

            if let error = viewModel.errorMessage {
                VStack {
                    ErrorBanner(message: error) {
                        viewModel.clearError()
                    }
                    Spacer()
                }
                .animation(.spring(response: 0.4), value: viewModel.errorMessage)
            }
        }
        .navigationTitle("")
        .navigationBarHidden(true)
        .onTapGesture {
            isEditorFocused = false
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Journal")
                .font(SerenFonts.title())
                .foregroundColor(SerenColors.textPrimary)

            Text("Write your thoughts and let AI help you understand them.")
                .font(SerenFonts.caption())
                .foregroundColor(SerenColors.textSecondary)
        }
    }

    private var editorCard: some View {
        VStack(alignment: .trailing, spacing: 8) {
            TextEditor(text: $viewModel.journalText)
                .font(SerenFonts.body())
                .foregroundColor(SerenColors.textPrimary)
                .scrollContentBackground(.hidden)
                .focused($isEditorFocused)
                .frame(minHeight: 200, maxHeight: 320)
                .padding(12)
                .background(SerenColors.cardBackground)
                .cornerRadius(14)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(
                            isEditorFocused ? SerenColors.accent.opacity(0.5) : SerenColors.cardBorder,
                            lineWidth: 1
                        )
                )
                .overlay(alignment: .topLeading) {
                    if viewModel.journalText.isEmpty {
                        Text("How are you feeling today? What's on your mind?")
                            .font(SerenFonts.body())
                            .foregroundColor(SerenColors.textSecondary.opacity(0.5))
                            .padding(.horizontal, 17)
                            .padding(.vertical, 20)
                            .allowsHitTesting(false)
                    }
                }

            characterCounter
        }
    }

    private var characterCounter: some View {
        Text("\(viewModel.characterCount)/\(JournalViewModel.maxCharacterCount)")
            .font(SerenFonts.caption(11))
            .foregroundColor(viewModel.isOverLimit ? SerenColors.negative : SerenColors.textSecondary)
    }

    private var analyzeButton: some View {
        AsyncButton {
            await viewModel.analyze()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "sparkles")
                Text("Analyze")
            }
        }
        .buttonStyle(SerenPrimaryButtonStyle(isEnabled: viewModel.canAnalyze))
        .disabled(!viewModel.canAnalyze)
    }
}
