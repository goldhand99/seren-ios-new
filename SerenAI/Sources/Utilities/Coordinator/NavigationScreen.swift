// NavigationScreen.swift

import SwiftUI

public enum NavigationScreen: Hashable {
    case generic(AnyView)

    public static func == (lhs: NavigationScreen, rhs: NavigationScreen) -> Bool {
        lhs.hashValue == rhs.hashValue
    }

    public func hash(into hasher: inout Hasher) {
        switch self {
        case .generic:
            hasher.combine("generic")
        }
    }
}
