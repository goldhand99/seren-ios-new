// NavigationStackWithCoordinator.swift

import SwiftUI

public enum NavigationStackEmbed {
    case root
    case embedded
}

public struct NavigationStackWithCoordinator<Content: View>: View {
    @ObservedObject var coordinator: NavigationFlowCoordinator
    let embed: NavigationStackEmbed
    let content: () -> Content

    public init(
        coordinator: NavigationFlowCoordinator,
        embed: NavigationStackEmbed = .root,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.coordinator = coordinator
        self.embed = embed
        self.content = content
    }

    public var body: some View {
        Group {
            switch embed {
            case .root:
                NavigationStack(path: $coordinator.path) {
                    content()
                        .navigationDestination(for: NavigationItem.self) { item in
                            coordinator.view(for: item.screen)
                        }
                }
            case .embedded:
                content()
            }
        }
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
