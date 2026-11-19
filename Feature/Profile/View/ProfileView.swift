import SwiftUI
//
//  ProfileView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct ProfileView: View {
    @State private var viewModel: ProfileViewModel
    @Environment(SessionState.self) private var session
    @Environment(FavoritesState.self) private var favorites
    @Environment(AppState.self) private var appState
    @AppStorage(AppConstants.Keys.notifications) private var notificationsEnabled = true

    init(viewModel: ProfileViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.l) {
                profileHeader
                statsRow
                settingsCard
                signOutButton
            }
            .padding(.horizontal, Spacing.l)
            .padding(.bottom, Spacing.xxl)
        }
        .scrollIndicators(.hidden)
        .screenBackground()
        .navigationTitle("Profile")
        .confirmationDialog("Sign out of The Book Lounge?", isPresented: $viewModel.isShowingSignOutDialog, titleVisibility: .visible) {
            Button("Sign out", role: .destructive) { session.signOut() }
            Button("Cancel", role: .cancel) {}
        }
    }

    // MARK: Header
    private var profileHeader: some View {
        VStack(spacing: Spacing.s) {
            Text(session.user?.initial ?? "B")
                .font(AppFont.display(38))
                .foregroundStyle(.white)
                .frame(width: 88, height: 88)
                .background(AppColors.ink, in: Circle())

            Text(session.user?.name ?? "Reader")
                .font(AppFont.title)
                .foregroundStyle(AppColors.ink)

            Text(session.user?.email ?? "")
                .font(AppFont.body)
                .foregroundStyle(AppColors.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, Spacing.m)
        .fadeIn()
    }

    // MARK: Stats
    private var statsRow: some View {
        HStack(spacing: Spacing.m) {
            stat(value: session.libraryIDs.count, title: "In library")
            stat(value: favorites.ids.count, title: "Favorites")
            stat(value: session.readingProgress.values.filter { $0 >= 1 }.count, title: "Finished")
        }
        .fadeIn(delay: 0.1)
    }

    private func stat(value: Int, title: String) -> some View {
        VStack(spacing: 2) {
            Text("\(value)")
                .font(AppFont.title)
                .foregroundStyle(AppColors.ink)
                .contentTransition(.numericText())
            Text(title)
                .font(AppFont.caption)
                .foregroundStyle(AppColors.inkSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.m)
        .cardStyle(radius: Radius.m)
        .animation(AppTheme.spring, value: value)
    }

    // MARK: Settings
    private var settingsCard: some View {
        VStack(spacing: 0) {
            Toggle(isOn: $notificationsEnabled) {
                row(symbol: "bell", title: "Notifications")
            }
            .tint(AppColors.accent)
            .padding(Spacing.m)

            Divider().padding(.leading, 56)

            Button {
                withAnimation { appState.resetOnboarding() }
            } label: {
                HStack {
                    row(symbol: "sparkles", title: "Replay onboarding")
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(AppColors.inkTertiary)
                }
                .padding(Spacing.m)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Divider().padding(.leading, 56)

            HStack {
                row(symbol: "info.circle", title: "Version")
                Spacer()
                Text(viewModel.appVersion)
                    .font(AppFont.body)
                    .foregroundStyle(AppColors.inkSecondary)
            }
            .padding(Spacing.m)
        }
        .cardStyle(radius: Radius.l)
        .fadeIn(delay: 0.2)
    }

    private func row(symbol: String, title: String) -> some View {
        HStack(spacing: Spacing.m) {
            Image(systemName: symbol)
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(AppColors.ink)
                .frame(width: 24)
            Text(title)
                .font(AppFont.callout)
                .foregroundStyle(AppColors.ink)
        }
    }

    private var signOutButton: some View {
        SecondaryButton(title: "Sign out", systemImage: "rectangle.portrait.and.arrow.right") {
            viewModel.isShowingSignOutDialog = true
        }
        .fadeIn(delay: 0.3)
    }
}
