// JournalViewModel.swift

import SwiftUI
import Combine

@MainActor
final class JournalViewModel: ObservableObject {
    @Published var journalText: String = ""
    @Published var analysis: JournalAnalysis?
    @Published var isAnalyzing: Bool = false
    @Published var errorMessage: String?

    static let maxCharacterCount = 2000

    private let apiService = JournalAPIService.shared

    var characterCount: Int {
        journalText.count
    }

    var isOverLimit: Bool {
        characterCount > Self.maxCharacterCount
    }

    var canAnalyze: Bool {
        !journalText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !isOverLimit
            && !isAnalyzing
    }

    func analyze() async {
        guard canAnalyze else { return }

        isAnalyzing = true
        errorMessage = nil

        do {
            let result = try await apiService.analyzeJournal(text: journalText)
            analysis = result
            HapticService.success()
        } catch {
            errorMessage = error.localizedDescription
            HapticService.error()
        }

        isAnalyzing = false
    }

    func clearError() {
        withAnimation {
            errorMessage = nil
        }
    }

    func reset() {
        journalText = ""
        analysis = nil
        errorMessage = nil
    }
}
