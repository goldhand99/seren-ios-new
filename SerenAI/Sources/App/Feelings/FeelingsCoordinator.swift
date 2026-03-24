// FeelingsCoordinator.swift

import SwiftUI

@MainActor
final class FeelingsCoordinator: NavigationFlowCoordinator {
    func showAddFeeling(onSave: @escaping (FeelingEntry) -> Void) {
        presentModal(.generic(AnyView(
            NavigationStack {
                AddFeelingView(onSave: { entry in
                    onSave(entry)
                    self.dismissModal()
                }, onCancel: {
                    self.dismissModal()
                })
            }
        )))
    }
}
