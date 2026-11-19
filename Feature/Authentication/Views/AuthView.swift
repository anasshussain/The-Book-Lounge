import SwiftUI
//
//  AuthView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct AuthView: View {
    @State private var viewModel: AuthViewModel
    @FocusState private var focusedField: Field?

    private enum Field { case name, email }

    init(viewModel: AuthViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xl) {
                header
                form
                actions
            }
            .padding(.horizontal, Spacing.l)
            .padding(.top, Spacing.xxl)
            .padding(.bottom, Spacing.xl)
        }
        .scrollDismissesKeyboard(.interactively)
        .scrollIndicators(.hidden)
        .screenBackground()
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Image(systemName: "books.vertical.fill")
                .font(.system(size: 34))
                .foregroundStyle(AppColors.accent)

            Text("Welcome to\nThe Book Lounge")
                .font(AppFont.display(36))
                .foregroundStyle(AppColors.ink)

            Text("live different lives.")
                .font(AppFont.handwritten(24))
                .foregroundStyle(AppColors.gold)
        }
        .fadeIn()
    }

    private var form: some View {
        VStack(spacing: Spacing.m) {
            field(title: "Your name", text: $viewModel.name, field: .name, symbol: "person")
                .textContentType(.name)
                .submitLabel(.next)
                .onSubmit { focusedField = .email }

            VStack(alignment: .leading, spacing: Spacing.xs) {
                field(title: "Email", text: $viewModel.email, field: .email, symbol: "envelope")
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.go)
                    .onSubmit { Task { await viewModel.submit() } }

                if let error = viewModel.emailError {
                    Text(error)
                        .font(AppFont.caption)
                        .foregroundStyle(AppColors.accent)
                        .transition(.opacity)
                }
            }
        }
        .animation(AppTheme.spring, value: viewModel.emailError)
        .fadeIn(delay: 0.15)
    }

    private var actions: some View {
        VStack(spacing: Spacing.s) {
            PrimaryButton(title: "Continue", isLoading: viewModel.isLoading) {
                focusedField = nil
                Task { await viewModel.submit() }
            }
            .disabled(!viewModel.canSubmit)
            .opacity(viewModel.canSubmit || viewModel.isLoading ? 1 : 0.45)

            SecondaryButton(title: "Continue as guest") {
                focusedField = nil
                Task { await viewModel.continueAsGuest() }
            }
            .disabled(viewModel.isLoading)
        }
        .fadeIn(delay: 0.3)
    }

    private func field(title: String, text: Binding<String>, field: Field, symbol: String) -> some View {
        HStack(spacing: Spacing.s) {
            Image(systemName: symbol)
                .foregroundStyle(AppColors.inkTertiary)
                .frame(width: 22)

            TextField(title, text: text)
                .font(AppFont.callout)
                .foregroundStyle(AppColors.ink)
                .focused($focusedField, equals: field)
        }
        .padding(.horizontal, Spacing.m)
        .frame(minHeight: 56)
        .cardStyle(radius: Radius.m)
    }
}

#Preview {
    AuthView(viewModel: AuthViewModel(session: SessionState()))
}
