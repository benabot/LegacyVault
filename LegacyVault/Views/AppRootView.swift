import SwiftUI

struct AppRootView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @AppStorage("legacyVault.hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some View {
        Group {
            if !vaultViewModel.vaultExists() || !hasCompletedOnboarding {
                OnboardingView(hasCompletedOnboarding: $hasCompletedOnboarding)
            } else if authViewModel.isUnlocked {
                MainTabView()
            } else {
                LockScreenView()
            }
        }
        .alert(
            "Erreur",
            isPresented: Binding(
                get: { vaultViewModel.errorMessage != nil },
                set: { if !$0 { vaultViewModel.errorMessage = nil } }
            )
        ) {
            Button("OK", role: .cancel) {
                vaultViewModel.errorMessage = nil
            }
        } message: {
            Text(vaultViewModel.errorMessage ?? "")
        }
    }
}
