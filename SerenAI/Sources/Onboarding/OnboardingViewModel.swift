// OnboardingViewModel.swift

import SwiftUI
import Combine

@MainActor
final class OnboardingViewModel: ObservableObject {
    @Published var currentPage: OnboardingPage = .welcome
    @Published var userName: String = ""

    private let keyStore = KeyStore.shared

    var canProceedFromName: Bool {
        !userName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func nextPage() {
        let allPages = OnboardingPage.allCases
        guard let currentIndex = allPages.firstIndex(of: currentPage),
              currentIndex + 1 < allPages.count else { return }
        withAnimation(.easeInOut(duration: 0.3)) {
            currentPage = allPages[currentIndex + 1]
        }
    }

    func saveName() {
        let trimmed = userName.trimmingCharacters(in: .whitespacesAndNewlines)
        keyStore.userName = trimmed
    }
}
