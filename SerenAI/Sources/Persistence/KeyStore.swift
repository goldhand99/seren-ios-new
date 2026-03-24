// KeyStore.swift

import Foundation

final class KeyStore {
    static let shared = KeyStore()

    @UserDefault("user_name", defaultValue: "")
    var userName: String

    @UserDefault("has_completed_onboarding", defaultValue: false)
    var hasCompletedOnboarding: Bool

    @UserDefault("is_logged_in", defaultValue: false)
    var isLoggedIn: Bool

    private init() {}

    func clearAll() {
        userName = ""
        hasCompletedOnboarding = false
        isLoggedIn = false
    }
}
