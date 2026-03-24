// NavigationFlowCoordinator.swift

import SwiftUI
import Combine

@MainActor
open class NavigationFlowCoordinator: ObservableObject {
    @Published public var path: [NavigationItem] = []
    @Published public var modal: NavigationItem?
    @Published public var fullscreen: NavigationItem?
    @Published public var bottomSheet: NavigationItem?
    @Published public var popup: NavigationItem?

    public init() {}

    public func push(_ screen: NavigationScreen) {
        path.append(NavigationItem(screen: screen))
    }

    public func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    public func popToRoot() {
        path.removeAll()
    }

    public func presentModal(_ screen: NavigationScreen) {
        modal = NavigationItem(screen: screen)
    }

    public func presentFullscreen(_ screen: NavigationScreen) {
        fullscreen = NavigationItem(screen: screen)
    }

    public func presentBottomSheet(_ screen: NavigationScreen) {
        bottomSheet = NavigationItem(screen: screen)
    }

    public func presentPopup(_ screen: NavigationScreen) {
        popup = NavigationItem(screen: screen)
    }

    public func dismissModal() {
        modal = nil
    }

    public func dismissFullscreen() {
        fullscreen = nil
    }

    public func dismissBottomSheet() {
        bottomSheet = nil
    }

    public func dismissPopup() {
        popup = nil
    }

    public func dismissAll() {
        modal = nil
        fullscreen = nil
        bottomSheet = nil
        popup = nil
    }

    @ViewBuilder
    public func view(for screen: NavigationScreen) -> some View {
        switch screen {
        case .generic(let view):
            view
        }
    }
}
