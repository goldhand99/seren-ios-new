// ProfileCoordinator.swift

import SwiftUI

@MainActor
final class ProfileCoordinator: NavigationFlowCoordinator {
    let onLogout: () -> Void

    init(onLogout: @escaping () -> Void) {
        self.onLogout = onLogout
    }

    func logout() {
        try? AuthService.shared.signOut()
        onLogout()
    }
}
