// MainAppCoordinatorView.swift

import SwiftUI

struct MainAppCoordinatorView: View {
    let onLogout: () -> Void

    @StateObject private var coordinator: MainAppCoordinator

    init(onLogout: @escaping () -> Void) {
        self.onLogout = onLogout
        _coordinator = StateObject(wrappedValue: MainAppCoordinator(onLogout: onLogout))
    }

    var body: some View {
        TabView(selection: $coordinator.selectedTab) {
            NavigationStackWithCoordinator(coordinator: coordinator.journalCoordinator) {
                JournalPageView(coordinator: coordinator.journalCoordinator)
            }
            .tabItem {
                Label(MainTab.journal.title, systemImage: MainTab.journal.icon)
            }
            .tag(MainTab.journal)

            NavigationStackWithCoordinator(coordinator: coordinator.feelingsCoordinator) {
                FeelingsPageView(coordinator: coordinator.feelingsCoordinator)
            }
            .tabItem {
                Label(MainTab.feelings.title, systemImage: MainTab.feelings.icon)
            }
            .tag(MainTab.feelings)

            NavigationStackWithCoordinator(coordinator: coordinator.profileCoordinator) {
                ProfilePageView(coordinator: coordinator.profileCoordinator)
            }
            .tabItem {
                Label(MainTab.profile.title, systemImage: MainTab.profile.icon)
            }
            .tag(MainTab.profile)
        }
        .tint(SerenColors.accent)
    }
}
