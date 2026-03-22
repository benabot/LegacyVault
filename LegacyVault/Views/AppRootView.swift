import SwiftUI

struct AppRootView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var vaultViewModel: VaultViewModel

    var body: some View {
        Group {
            if !vaultViewModel.vaultExists() {
                OnboardingView()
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
