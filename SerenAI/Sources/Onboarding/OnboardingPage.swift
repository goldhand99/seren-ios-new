// OnboardingPage.swift

import Foundation

enum OnboardingPage: Int, CaseIterable {
    case welcome
    case name
    case done

    var isLast: Bool {
        self == .done
    }
}
