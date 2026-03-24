// AuthService.swift

import Foundation
import AuthenticationServices
import FirebaseAuth

@MainActor
final class AuthService: ObservableObject {
    static let shared = AuthService()

    @Published var isAuthenticated: Bool = false
    @Published var currentUserName: String = ""

    private var currentNonce: String?

    private init() {
        checkAuthState()
    }

    func checkAuthState() {
        isAuthenticated = Auth.auth().currentUser != nil
        if let user = Auth.auth().currentUser {
            currentUserName = user.displayName ?? KeyStore.shared.userName
        }
    }

    func handleAppleSignIn(result: Result<ASAuthorization, Error>) async throws {
        switch result {
        case .success(let authorization):
            guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential,
                  let appleIDToken = appleIDCredential.identityToken,
                  let idTokenString = String(data: appleIDToken, encoding: .utf8) else {
                throw AuthError.invalidCredential
            }

            let credential = OAuthProvider.appleCredential(
                withIDToken: idTokenString,
                rawNonce: nil,
                fullName: appleIDCredential.fullName
            )

            _ = try await Auth.auth().signIn(with: credential)

            if let fullName = appleIDCredential.fullName {
                let name = PersonNameComponentsFormatter.localizedString(from: fullName, style: .default)
                if !name.isEmpty {
                    KeyStore.shared.userName = name
                    currentUserName = name
                }
            }

            isAuthenticated = true
            KeyStore.shared.isLoggedIn = true

        case .failure(let error):
            throw error
        }
    }

    func signOut() throws {
        try Auth.auth().signOut()
        isAuthenticated = false
        KeyStore.shared.isLoggedIn = false
    }
}

enum AuthError: LocalizedError {
    case invalidCredential
    case signInFailed(String)

    var errorDescription: String? {
        switch self {
        case .invalidCredential:
            return "Invalid sign in credentials"
        case .signInFailed(let message):
            return message
        }
    }
}
