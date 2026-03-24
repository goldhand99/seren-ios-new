// AppRootView.swift

import SwiftUI

struct AppRootView: View {
    @StateObject private var appViewModel = AppViewModel()

    var body: some View {
        ZStack {
            SerenColors.background
                .ignoresSafeArea()

            switch appViewModel.currentFlow {
            case .splash:
                SplashView()
                    .transition(.opacity)

            case .onboarding:
                OnboardingContainerView(
                    onComplete: { appViewModel.completeOnboarding() }
                )
                .transition(.opacity)

            case .main:
                MainAppCoordinatorView(
                    onLogout: { appViewModel.logout() }
                )
                .transition(.opacity)
            }
        }
        .preferredColorScheme(.dark)
    }
}
