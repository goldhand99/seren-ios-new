// JournalAPIService.swift

import Foundation

final class JournalAPIService {
    static let shared = JournalAPIService()

    private let client = APIClient.shared

    private init() {}

    func analyzeJournal(text: String) async throws -> JournalAnalysis {
        try await client.post(
            path: "/journal/analyze",
            body: ["text": text]
        )
    }
}
