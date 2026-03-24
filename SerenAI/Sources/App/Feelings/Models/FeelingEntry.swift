// FeelingEntry.swift

import Foundation

struct FeelingEntry: Codable, Identifiable, Equatable {
    let id: UUID
    let emotion: Emotion
    let note: String
    let date: Date

    init(id: UUID = UUID(), emotion: Emotion, note: String = "", date: Date = Date()) {
        self.id = id
        self.emotion = emotion
        self.note = note
        self.date = date
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    var relativeDateString: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}
