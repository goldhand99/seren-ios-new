// MainAppCoordinator.swift

import SwiftUI

enum MainTab: Int, CaseIterable {
    case journal
    case feelings
    case profile

    var title: String {
        switch self {
        case .journal: return "Journal"
        case .feelings: return "Feelings"
        case .profile: return "Profile"
        }
    }

    var icon: String {
        switch self {
        case .journal: return "pencil.line"
        case .feelings: return "heart.fill"
        case .profile: return "person.fill"
        }
    }
}

@MainActor
final class MainAppCoordinator: ObservableObject {
    @Published var selectedTab: MainTab = .journal

    let journalCoordinator = JournalCoordinator()
    let feelingsCoordinator = FeelingsCoordinator()
    let profileCoordinator: ProfileCoordinator

    init(onLogout: @escaping () -> Void) {
        self.profileCoordinator = ProfileCoordinator(onLogout: onLogout)
    }
}
