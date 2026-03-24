// AppViewModel.swift

import SwiftUI
import Combine

enum AppFlow {
    case splash
    case onboarding
    case main
}

@MainActor
final class AppViewModel: ObservableObject {
    @Published var currentFlow: AppFlow = .splash

    private let keyStore = KeyStore.shared

    init() {
        startSplash()
    }

    private func startSplash() {
        currentFlow = .splash
        Task {
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            withAnimation(.easeInOut(duration: 0.5)) {
                if keyStore.hasCompletedOnboarding {
                    currentFlow = .main
                } else {
                    currentFlow = .onboarding
                }
            }
        }
    }

    func completeOnboarding() {
        keyStore.hasCompletedOnboarding = true
        withAnimation(.easeInOut(duration: 0.5)) {
            currentFlow = .main
        }
    }

    func logout() {
        keyStore.clearAll()
        FeelingStore.shared.clearAll()
        withAnimation(.easeInOut(duration: 0.5)) {
            currentFlow = .onboarding
        }
    }
}
