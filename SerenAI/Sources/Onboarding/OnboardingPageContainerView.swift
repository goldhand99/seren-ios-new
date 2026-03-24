// OnboardingPageContainerView.swift

import SwiftUI

struct OnboardingPageContainerView: View {
    @ObservedObject var viewModel: OnboardingViewModel
    @ObservedObject var coordinator: OnboardingCoordinator

    var body: some View {
        ZStack {
            SerenColors.background
                .ignoresSafeArea()

            VStack {
                pageIndicator

                Spacer()

                Group {
                    switch viewModel.currentPage {
                    case .welcome:
                        WelcomePageView {
                            viewModel.nextPage()
                        }
                    case .name:
                        NamePageView(
                            name: $viewModel.userName,
                            canProceed: viewModel.canProceedFromName
                        ) {
                            viewModel.saveName()
                            viewModel.nextPage()
                        }
                    case .done:
                        doneView
                    }
                }
                .transition(.asymmetric(
                    insertion: .move(edge: .trailing).combined(with: .opacity),
                    removal: .move(edge: .leading).combined(with: .opacity)
                ))

                Spacer()
            }
        }
        .navigationBarHidden(true)
    }

    private var pageIndicator: some View {
        HStack(spacing: 8) {
            ForEach(OnboardingPage.allCases, id: \.rawValue) { page in
                Capsule()
                    .fill(page == viewModel.currentPage ? SerenColors.accent : SerenColors.cardBorder)
                    .frame(width: page == viewModel.currentPage ? 24 : 8, height: 8)
                    .animation(.easeInOut(duration: 0.3), value: viewModel.currentPage)
            }
        }
        .padding(.top, 20)
    }

    private var doneView: some View {
        VStack(spacing: 24) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 64))
                .foregroundColor(SerenColors.accent)

            Text("You're all set, \(viewModel.userName)!")
                .font(SerenFonts.title())
                .foregroundColor(SerenColors.textPrimary)
                .multilineTextAlignment(.center)

            Text("Let's begin your mindfulness journey.")
                .font(SerenFonts.body())
                .foregroundColor(SerenColors.textSecondary)

            Button("Get Started") {
                HapticService.success()
                coordinator.complete()
            }
            .buttonStyle(SerenPrimaryButtonStyle())
            .padding(.horizontal, 40)
            .padding(.top, 16)
        }
        .padding(.horizontal, 32)
    }
}
