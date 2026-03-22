import SwiftUI

@main
struct LegacyVaultApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var vaultViewModel = VaultViewModel()

    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environmentObject(authViewModel)
                .environmentObject(vaultViewModel)
                .tint(.indigo)
                .onAppear {
                    if vaultViewModel.vaultExists() {
                        vaultViewModel.loadVault()
                    }
                    authViewModel.configureAutoLock(seconds: vaultViewModel.vault.settings.autoLockSeconds)
                    authViewModel.startAutoLockTimer()
                }
                .onChange(of: scenePhase) { _, newPhase in
                    if newPhase == .background {
                        authViewModel.lock()
                    }
                }
        }
    }
}
