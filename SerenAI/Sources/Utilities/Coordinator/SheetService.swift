// SheetService.swift

import SwiftUI

@MainActor
public final class SheetService: ObservableObject {
    public static let shared = SheetService()

    @Published public var activeSheet: NavigationItem?

    private init() {}

    public func present(_ screen: NavigationScreen) {
        activeSheet = NavigationItem(screen: screen)
    }

    public func dismiss() {
        activeSheet = nil
    }
}
