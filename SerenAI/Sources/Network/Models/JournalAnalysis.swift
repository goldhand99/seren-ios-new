// JournalAnalysis.swift

import Foundation

struct JournalAnalysis: Codable, Equatable {
    let positive: [String]
    let negative: [String]
    let patterns: [Pattern]

    struct Pattern: Codable, Equatable, Identifiable {
        let phrase: String
        let explanation: String

        var id: String { phrase }
    }
}
