import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @EnvironmentObject private var authViewModel: AuthViewModel

    @Binding var hasCompletedOnboarding: Bool
    @State private var biometricsEnabled = true
    @State private var shareSensitiveEntries = false
    @State private var vaultCreated = false
    @State private var showLearnMore = false

    var body: some View {
        ZStack {
            LegacyBackgroundView()

            ScrollView {
                VStack(spacing: 22) {
                    Spacer(minLength: 12)

                    LegacyLogoView(size: 96, showsWordmark: false)

                    VStack(spacing: 10) {
                        Text("Preparez un outil testamentaire local")
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.center)

                        Text("Legacy Vault conserve localement les consignes, contacts et informations importantes que vous voulez garder sous la main ou transmettre a un proche selon vos choix de partage.")
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    LegacyCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("A quoi sert cet outil testamentaire ?")
                                .font(.headline)

                            Text("L'app vous aide a reunir des informations utiles pour vous ou un proche: notes critiques, details pratiques, elements administratifs et contenus a transmettre seulement quand vous le decidez.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    LegacyCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Comment vous connecter ensuite")
                                .font(.headline)

                            onboardingStep(
                                number: "1",
                                title: "Creer le coffre",
                                message: "Touchez Creer le coffre pour initialiser votre coffre local et choisir si Face ID est active."
                            )

                            onboardingStep(
                                number: "2",
                                title: "Deverrouiller l'app",
                                message: "Sur l'ecran suivant, utilisez Face ID si disponible ou le code de l'iPhone."
                            )

                            onboardingStep(
                                number: "3",
                                title: "Revenir quand vous voulez",
                                message: "Le coffre se reverrouille automatiquement apres inactivite ou quand l'app passe en arriere-plan."
                            )
                        }
                    }

                    LegacyCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Ensuite, vous arriverez sur l'ecran de verrouillage")
                                .font(.headline)
                            Text("Pour ouvrir le coffre, touchez Face ID si l'option est disponible, sinon touchez le bouton de code de l'iPhone.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    LegacyCard {
                        VStack(alignment: .leading, spacing: 14) {
                            onboardingBullet(
                                systemImage: "lock.fill",
                                title: "Chiffrement de bout en bout",
                                message: "Seul vous possedez la cle de dechiffrement. Ni nous, ni l'app n'y avons acces."
                            )

                            onboardingBullet(
                                systemImage: "faceid",
                                title: "Securite biometrique",
                                message: "Utilisez Face ID pour un acces instantane et hautement securise."
                            )

                            onboardingBullet(
                                systemImage: "externaldrive.badge.checkmark",
                                title: "Zero cloud par defaut",
                                message: "Vos fichiers restent stockes localement dans l'enclave securisee de votre iPhone."
                            )
                        }
                    }

                    LegacyCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Partage des donnees sensibles")
                                .font(.headline)

                            Toggle("Partager aussi les donnees sensibles", isOn: $shareSensitiveEntries)
                                .font(.body.weight(.medium))

                            Text("Desactive par defaut. Activez cette option seulement si vous souhaitez que les exports et le pack d'urgence puissent inclure ces informations.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)

                            Text("Vous pourrez modifier ce choix plus tard dans Reglages.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }

                    LegacyCard {
                        Toggle("Activer Face ID / Touch ID", isOn: $biometricsEnabled)
                            .font(.headline)
                    }

                    Text("En continuant, vous acceptez les conditions d'utilisation et notre politique de confidentialite stricte.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    if vaultCreated {
                        LegacyCard {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Coffre pret")
                                    .font(.headline)
                                Text("Vous pouvez prendre le temps de relire l'onboarding avant de passer a l'ecran de verrouillage.")
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        Button {
                            hasCompletedOnboarding = true
                        } label: {
                            Text("Aller a l'ecran de verrouillage")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                        .controlSize(.large)
                    } else {
                        Button {
                            vaultViewModel.createVault(
                                name: "Legacy Vault",
                                biometricsEnabled: biometricsEnabled,
                                shareSensitiveEntries: shareSensitiveEntries
                            )
                            if biometricsEnabled {
                                authViewModel.configureAutoLock(seconds: 60)
                            }
                            vaultCreated = true
                        } label: {
                            Text("Creer le coffre")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                        .controlSize(.large)
                    }

                    Text("Apres creation, l'app reste sur cet ecran jusqu'a ce que vous choisissiez de continuer.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    Button("En savoir plus") {
                        showLearnMore = true
                    }
                    .font(.headline)
                    .tint(.indigo)

                    Spacer(minLength: 24)
                }
                .padding(24)
            }
        }
        .sheet(isPresented: $showLearnMore) {
            NavigationStack {
                ScrollView {
                    LegacyCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Pourquoi ce coffre est local")
                                .font(.title3.bold())
                            Text("Legacy Vault est un outil testamentaire local. Les donnees ne sont pas synchronisees et ne sont pas envoyees vers un serveur dans le MVP.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                            Text("Le but est de proteger des informations utiles sans exposer de secrets inutiles.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(24)
                }
                .navigationTitle("En savoir plus")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        LegacyDismissButton()
                    }
                }
            }
        }
        .onAppear {
            vaultCreated = vaultViewModel.vaultExists()
            if vaultCreated {
                biometricsEnabled = vaultViewModel.vault.settings.biometricsEnabled
                shareSensitiveEntries = vaultViewModel.vault.settings.shareSensitiveEntries
            }
        }
        .onChange(of: biometricsEnabled) { _, _ in
            persistPreparedSettingsIfNeeded()
        }
        .onChange(of: shareSensitiveEntries) { _, _ in
            persistPreparedSettingsIfNeeded()
        }
    }

    private func persistPreparedSettingsIfNeeded() {
        guard vaultCreated else { return }

        var settings = vaultViewModel.vault.settings
        settings.biometricsEnabled = biometricsEnabled
        settings.shareSensitiveEntries = shareSensitiveEntries
        vaultViewModel.updateSettings(settings)
    }

    @ViewBuilder
    private func onboardingBullet(systemImage: String, title: String, message: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(.indigo)
                .frame(width: 34, height: 34)
                .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    @ViewBuilder
    private func onboardingStep(number: String, title: String, message: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(.indigo)
                .frame(width: 28, height: 28)
                .background(Color.indigo.opacity(0.12), in: Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
