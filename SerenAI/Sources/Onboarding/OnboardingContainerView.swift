// OnboardingContainerView.swift

import SwiftUI

struct OnboardingContainerView: View {
    let onComplete: () -> Void

    @StateObject private var coordinator: OnboardingCoordinator
    @StateObject private var viewModel = OnboardingViewModel()

    init(onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
        _coordinator = StateObject(wrappedValue: OnboardingCoordinator(onComplete: onComplete))
    }

    var body: some View {
        NavigationStackWithCoordinator(coordinator: coordinator) {
            OnboardingPageContainerView(
                viewModel: viewModel,
                coordinator: coordinator
            )
        }
    }
}
