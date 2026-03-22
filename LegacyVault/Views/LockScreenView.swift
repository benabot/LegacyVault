import SwiftUI

struct LockScreenView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var vaultViewModel: VaultViewModel

    var body: some View {
        ZStack {
            LegacyBackgroundView()

            VStack(spacing: 18) {
                Spacer()

                LegacyLogoView(size: 96, showsWordmark: false)

                VStack(spacing: 8) {
                    Text("Coffre Verrouille")
                        .font(.largeTitle.bold())
                        .multilineTextAlignment(.center)
                    Text("Votre securite est notre priorite")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                if authViewModel.isAuthenticating {
                    ProgressView()
                        .padding(.top, 8)
                }

                if let message = authViewModel.authErrorMessage {
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                        .padding(.top, 6)
                }

                VStack(spacing: 12) {
                    Button {
                        Task { await authViewModel.unlockWithBiometrics() }
                    } label: {
                        Label("Deverrouiller avec Face ID", systemImage: "faceid")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
                    .disabled(!vaultViewModel.vault.settings.biometricsEnabled || !authViewModel.biometricsAvailable || authViewModel.isAuthenticating)
                    .opacity(vaultViewModel.vault.settings.biometricsEnabled && authViewModel.biometricsAvailable ? 1 : 0.45)

                    Button {
                        Task { await authViewModel.unlockWithCode() }
                    } label: {
                        Text("Utiliser le code")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.bordered)
                    .tint(.indigo)
                    .disabled(authViewModel.isAuthenticating)
                }
                .padding(.top, 12)

                Text("Chiffrement AES-256")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .tracking(1.2)
                    .padding(.top, 14)

                LegacyCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Comment vous connecter")
                            .font(.headline)
                        Text("Touchez Face ID si l'option est disponible. Sinon, touchez Utiliser le code puis saisissez le code de l'iPhone.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                if !authViewModel.biometricsAvailable {
                    SecurityNoticeView(
                        title: "Test sur simulateur",
                        message: "Pour valider l'authentification, configure le code du simulateur ou active Face ID dans Features > Face ID > Enrolled. Sur iPhone reel, utilise Face ID ou le code de l'appareil."
                    )
                    .padding(.top, 8)
                }

                Spacer()
            }
            .padding(24)
        }
    }
}
