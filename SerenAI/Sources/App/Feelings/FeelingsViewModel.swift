// FeelingsViewModel.swift

import SwiftUI
import Combine

@MainActor
final class FeelingsViewModel: ObservableObject {
    @Published var entries: [FeelingEntry] = []

    private let store = FeelingStore.shared

    init() {
        loadEntries()
    }

    func loadEntries() {
        entries = store.load()
    }

    func addEntry(_ entry: FeelingEntry) {
        store.add(entry)
        loadEntries()
    }

    func deleteEntries(at offsets: IndexSet) {
        store.delete(at: offsets)
        loadEntries()
    }

    var isEmpty: Bool {
        entries.isEmpty
    }
}
