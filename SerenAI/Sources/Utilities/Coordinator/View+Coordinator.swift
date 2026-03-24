// View+Coordinator.swift

import SwiftUI

extension View {
    public func coordinated(with coordinator: NavigationFlowCoordinator) -> some View {
        self.modifier(CoordinatedViewModifier(coordinator: coordinator))
    }
}
