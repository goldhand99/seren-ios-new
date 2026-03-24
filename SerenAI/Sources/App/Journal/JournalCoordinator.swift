// JournalCoordinator.swift

import SwiftUI

@MainActor
final class JournalCoordinator: NavigationFlowCoordinator {
    func showResults(_ analysis: JournalAnalysis) {
        push(.generic(AnyView(JournalResultView(analysis: analysis))))
    }
}
