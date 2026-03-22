import SwiftUI

struct AppLaunchView: View {
    @State private var showingSplash = true

    var body: some View {
        ZStack {
            if showingSplash {
                SplashView()
                    .transition(.opacity)
            } else {
                AppRootView()
                    .transition(.opacity)
            }
        }
        .task {
            guard showingSplash else { return }
            try? await Task.sleep(for: .seconds(1.15))
            withAnimation(.easeInOut(duration: 0.35)) {
                showingSplash = false
            }
        }
    }
}

@main
struct LegacyVaultApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var vaultViewModel = VaultViewModel()

    var body: some Scene {
        WindowGroup {
            AppLaunchView()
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
