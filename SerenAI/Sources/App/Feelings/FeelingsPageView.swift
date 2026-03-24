// FeelingsPageView.swift

import SwiftUI

struct FeelingsPageView: View {
    @ObservedObject var coordinator: FeelingsCoordinator
    @StateObject private var viewModel = FeelingsViewModel()

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            SerenColors.background
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                header
                    .padding(.horizontal, 20)

                if viewModel.isEmpty {
                    emptyState
                } else {
                    entriesList
                }
            }
            .padding(.top, 20)

            addButton
        }
        .navigationTitle("")
        .navigationBarHidden(true)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Feelings Log")
                .font(SerenFonts.title())
                .foregroundColor(SerenColors.textPrimary)

            Text("Track your emotional journey over time.")
                .font(SerenFonts.caption())
                .foregroundColor(SerenColors.textSecondary)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()

            Image(systemName: "heart.text.square")
                .font(.system(size: 48))
                .foregroundColor(SerenColors.textSecondary.opacity(0.5))

            Text("No feelings logged yet")
                .font(SerenFonts.heading())
                .foregroundColor(SerenColors.textSecondary)

            Text("Tap the + button to log how you're feeling.")
                .font(SerenFonts.caption())
                .foregroundColor(SerenColors.textSecondary.opacity(0.7))

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    private var entriesList: some View {
        ScrollView {
            LazyVStack(spacing: 10) {
                ForEach(viewModel.entries) { entry in
                    FeelingsEntryRow(entry: entry)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 80)
        }
    }

    private var addButton: some View {
        Button {
            HapticService.light()
            coordinator.showAddFeeling { entry in
                viewModel.addEntry(entry)
            }
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 22, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(SerenColors.accent)
                .clipShape(Circle())
                .shadow(color: SerenColors.accent.opacity(0.4), radius: 8, y: 4)
        }
        .padding(24)
    }
}
