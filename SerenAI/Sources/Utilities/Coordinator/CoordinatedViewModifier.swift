// CoordinatedViewModifier.swift

import SwiftUI

public struct CoordinatedViewModifier: ViewModifier {
    @ObservedObject var coordinator: NavigationFlowCoordinator

    public func body(content: Content) -> some View {
        content
            .sheet(item: $coordinator.modal) { item in
                coordinator.view(for: item.screen)
            }
            .fullScreenCover(item: $coordinator.fullscreen) { item in
                coordinator.view(for: item.screen)
            }
            .overlay {
                if let popup = coordinator.popup {
                    coordinator.view(for: popup.screen)
                        .transition(.opacity)
                }
            }
    }
}
