// Emotion.swift

import Foundation

enum Emotion: String, CaseIterable, Codable, Identifiable {
    case happy, calm, grateful, excited, proud
    case hopeful, loved, content
    case anxious, sad, angry, frustrated, overwhelmed
    case lonely, tired, stressed
    case confused, numb, scared, disappointed

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .calm: return "😌"
        case .grateful: return "🙏"
        case .excited: return "🎉"
        case .proud: return "💪"
        case .hopeful: return "🌟"
        case .loved: return "❤️"
        case .content: return "😇"
        case .anxious: return "😰"
        case .sad: return "😢"
        case .angry: return "😤"
        case .frustrated: return "😣"
        case .overwhelmed: return "😵"
        case .lonely: return "💔"
        case .tired: return "😴"
        case .stressed: return "😩"
        case .confused: return "🤔"
        case .numb: return "😐"
        case .scared: return "😨"
        case .disappointed: return "😞"
        }
    }

    var label: String {
        rawValue.capitalized
    }

    var isPositive: Bool {
        switch self {
        case .happy, .calm, .grateful, .excited, .proud, .hopeful, .loved, .content:
            return true
        default:
            return false
        }
    }
}
