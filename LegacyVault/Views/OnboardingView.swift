import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @EnvironmentObject private var authViewModel: AuthViewModel

    @State private var biometricsEnabled = true
    @State private var showLearnMore = false

    var body: some View {
        ZStack {
            LegacyBackgroundView()

            ScrollView {
                VStack(spacing: 22) {
                    Spacer(minLength: 12)

                    LegacyLogoView(size: 96, showsWordmark: false)

                    VStack(spacing: 10) {
                        Text("Preparez un coffre local pour vos informations essentielles")
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.center)

                        Text("Legacy Vault conserve localement les consignes, contacts et informations importantes que vous voulez garder sous la main ou transmettre en cas d'urgence.")
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    LegacyCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("A quoi sert l'app ?")
                                .font(.headline)

                            Text("L'app vous aide a reunir des informations utiles pour vous ou un proche: notes critiques, details pratiques, elements administratifs et contenus a partager seulement quand vous le decidez.")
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
                                message: "Touchez Continuer pour initialiser votre coffre local et choisir si Face ID est active."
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
                        Toggle("Activer Face ID / Touch ID", isOn: $biometricsEnabled)
                            .font(.headline)
                    }

                    Text("En continuant, vous acceptez les conditions d'utilisation et notre politique de confidentialite stricte.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    Button {
                        vaultViewModel.createVault(name: "Legacy Vault", biometricsEnabled: biometricsEnabled)
                        if biometricsEnabled {
                            authViewModel.configureAutoLock(seconds: 60)
                        }
                    } label: {
                        Text("Creer le coffre et continuer")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
                    .controlSize(.large)

                    Text("Vous arriverez ensuite sur l'ecran de verrouillage pour vous connecter avec Face ID ou le code de l'iPhone.")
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
                            Text("Legacy Vault garde tout sur votre appareil. Les donnees ne sont pas synchronisees et ne sont pas envoyees vers un serveur dans le MVP.")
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
            }
        }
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
