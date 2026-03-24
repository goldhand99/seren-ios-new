// FeelingStore.swift

import Foundation

final class FeelingStore {
    static let shared = FeelingStore()

    private let key = "feelings_entries"
    private let store = UserDefaultsStore.shared

    private init() {}

    func save(_ entries: [FeelingEntry]) {
        store.set(entries, forKey: key)
    }

    func load() -> [FeelingEntry] {
        store.get(forKey: key) ?? []
    }

    func add(_ entry: FeelingEntry) {
        var entries = load()
        entries.insert(entry, at: 0)
        save(entries)
    }

    func delete(at offsets: IndexSet) {
        var entries = load()
        entries.remove(atOffsets: offsets)
        save(entries)
    }

    func clearAll() {
        save([])
    }
}
