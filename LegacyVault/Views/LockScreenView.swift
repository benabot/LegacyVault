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
                    Text("Coffre verrouille")
                        .font(.largeTitle.bold())
                        .multilineTextAlignment(.center)
                    Text("Touchez Face ID ou le code de l'iPhone pour ouvrir votre coffre.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Comment l'ouvrir")
                            .font(.headline)
                        Text(authViewModel.isRunningInSimulator ? "Sur simulateur, utilisez le bouton de test ci-dessous. Aucun code iPhone n'est requis." : "Sur un iPhone reel, utilisez Face ID ou le code de l'appareil.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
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
                    if vaultViewModel.vault.settings.biometricsEnabled && authViewModel.biometricsAvailable {
                        Button {
                            Task { await authViewModel.unlockWithBiometrics() }
                        } label: {
                            Label("Deverrouiller avec Face ID", systemImage: "faceid")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                        }
                        .buttonStyle(.bordered)
                        .tint(.indigo)
                        .disabled(authViewModel.isAuthenticating)
                    } else {
                        SecurityNoticeView(
                            title: "Face ID indisponible ici",
                            message: "Le bouton principal est le code de l'iPhone. Si vous voulez tester Face ID, activez-le d'abord dans le simulateur ou utilisez un appareil reel."
                        )
                    }

                    Button {
                        Task { await authViewModel.unlockWithCode() }
                    } label: {
                        Text(authViewModel.isRunningInSimulator ? "Deverrouiller en mode simulateur" : "Deverrouiller avec le code de l'iPhone")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
                    .disabled(authViewModel.isAuthenticating)
                }
                .padding(.top, 12)

                Text("Chiffrement AES-256")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .tracking(1.2)
                    .padding(.top, 14)

                if !authViewModel.biometricsAvailable {
                    Text(authViewModel.isRunningInSimulator ? "Le bouton de test ouvre directement le coffre sur simulateur." : "Test sur simulateur: configure l'authentification dans le simulateur, puis utilise le bouton de code de l'iPhone.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                }

                Spacer()
            }
            .padding(24)
        }
    }
}
