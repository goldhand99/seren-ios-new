// OnboardingCoordinator.swift

import SwiftUI

@MainActor
final class OnboardingCoordinator: NavigationFlowCoordinator {
    let onComplete: () -> Void

    init(onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
    }

    func complete() {
        onComplete()
    }
}
