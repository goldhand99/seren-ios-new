// NavigationItem.swift

import Foundation

public struct NavigationItem: Identifiable, Hashable {
    public let id: UUID
    public let screen: NavigationScreen

    public init(id: UUID = UUID(), screen: NavigationScreen) {
        self.id = id
        self.screen = screen
    }

    public static func == (lhs: NavigationItem, rhs: NavigationItem) -> Bool {
        lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
