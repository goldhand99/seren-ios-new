// ProfilePageView.swift

import SwiftUI

struct ProfilePageView: View {
    @ObservedObject var coordinator: ProfileCoordinator
    @State private var showLogoutConfirmation = false

    private var userName: String {
        let name = KeyStore.shared.userName
        return name.isEmpty ? "User" : name
    }

    var body: some View {
        ZStack {
            SerenColors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    profileHeader
                    aboutSection
                    logoutButton
                }
                .padding(20)
            }
        }
        .navigationTitle("")
        .navigationBarHidden(true)
        .alert("Log Out", isPresented: $showLogoutConfirmation) {
            Button("Cancel", role: .cancel) {}
            Button("Log Out", role: .destructive) {
                coordinator.logout()
            }
        } message: {
            Text("Are you sure you want to log out? Your local data will be cleared.")
        }
    }

    private var profileHeader: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 72))
                .foregroundColor(SerenColors.accent)

            Text(userName)
                .font(SerenFonts.title())
                .foregroundColor(SerenColors.textPrimary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
    }

    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("About")
                .font(SerenFonts.heading(18))
                .foregroundColor(SerenColors.textPrimary)

            infoRow(icon: "brain.head.profile", title: "SerenAI", subtitle: "Your mindful companion")
            infoRow(icon: "lock.shield", title: "Privacy", subtitle: "Your journal entries are analyzed securely")
            infoRow(icon: "heart.fill", title: "Feelings", subtitle: "Track your emotions over time")
        }
        .padding(20)
        .background(SerenColors.cardBackground)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(SerenColors.cardBorder, lineWidth: 1)
        )
    }

    private func infoRow(icon: String, title: String, subtitle: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(SerenColors.accent)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(SerenFonts.body())
                    .foregroundColor(SerenColors.textPrimary)

                Text(subtitle)
                    .font(SerenFonts.caption())
                    .foregroundColor(SerenColors.textSecondary)
            }
        }
    }

    private var logoutButton: some View {
        Button("Log Out") {
            showLogoutConfirmation = true
        }
        .buttonStyle(SerenSecondaryButtonStyle())
    }
}
