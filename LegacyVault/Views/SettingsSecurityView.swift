import SwiftUI

struct SettingsSecurityView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @EnvironmentObject private var authViewModel: AuthViewModel

    @State private var biometricsEnabled = true
    @State private var autoLockSeconds = 60
    @State private var shareSensitiveEntries = false

    private let autoLockOptions: [Int] = [0, 60, 300]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Reglages")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Authentification")
                            .font(.headline)

                        Toggle("Verrouillage Face ID", isOn: $biometricsEnabled)
                            .disabled(!authViewModel.biometricsAvailable)

                        Text(authViewModel.biometricsAvailable
                             ? "L'authentification biometrique reste la protection principale."
                             : "Face ID n'est pas disponible sur cet appareil.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Delai d'auto-verrouillage")
                            .font(.headline)

                        HStack(spacing: 10) {
                            ForEach(autoLockOptions, id: \.self) { option in
                                CategoryChip(
                                    title: autoLockLabel(option),
                                    selected: autoLockSeconds == option
                                ) {
                                    autoLockSeconds = option
                                    persistSettings()
                                }
                            }
                        }
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Partage testamentaire")
                            .font(.headline)

                        Toggle("Partager aussi les donnees sensibles", isOn: $shareSensitiveEntries)

                        Text("Desactive par defaut. Ce reglage definit le comportement par defaut des exports PDF et du pack d'urgence.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Donnees & assistance")
                            .font(.headline)

                        NavigationLink {
                            PDFExportView()
                        } label: {
                            settingsRow(title: "Exporter mes donnees", systemImage: "square.and.arrow.up")
                        }

                        NavigationLink {
                            SecurityInfoView(includesSensitiveEntries: shareSensitiveEntries)
                        } label: {
                            settingsRow(title: "Aide & securite", systemImage: "questionmark.circle")
                        }
                    }
                }

                SecurityNoticeView(
                    title: "Par defaut, la securite prime",
                    message: "Les options dangereuses doivent rester explicites et les donnees sensibles ne doivent jamais etre affichees par accident."
                )

                Text("Version \(appVersion)")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 6)
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Réglages")
        .onAppear {
            biometricsEnabled = vaultViewModel.vault.settings.biometricsEnabled
            autoLockSeconds = vaultViewModel.vault.settings.autoLockSeconds
            shareSensitiveEntries = vaultViewModel.vault.settings.shareSensitiveEntries
        }
        .onChange(of: biometricsEnabled) { _, _ in
            persistSettings()
        }
        .onChange(of: shareSensitiveEntries) { _, _ in
            persistSettings()
        }
    }

    private func persistSettings() {
        let settings = VaultSettings(
            biometricsEnabled: biometricsEnabled,
            autoLockSeconds: autoLockSeconds,
            shareSensitiveEntries: shareSensitiveEntries
        )
        vaultViewModel.updateSettings(settings)
        authViewModel.configureAutoLock(seconds: autoLockSeconds)
    }

    private func autoLockLabel(_ seconds: Int) -> String {
        switch seconds {
        case 0: return "Immediat"
        case 60: return "1 min"
        case 300: return "5 min"
        default: return "\(seconds / 60) min"
        }
    }

    private var appVersion: String {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "\(version) (\(build))"
    }

    @ViewBuilder
    private func settingsRow(title: String, systemImage: String) -> some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundStyle(.indigo)
                .frame(width: 28)
            Text(title)
                .font(.body.weight(.medium))
                .foregroundStyle(.primary)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
        }
    }
}

private struct SecurityInfoView: View {
    let includesSensitiveEntries: Bool

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                LegacySectionHeader("Securite")
                SecurityNoticeView(
                    title: "Tout reste local",
                    message: "Legacy Vault fonctionne sans backend et sans synchronisation cloud dans le MVP."
                )
                SecurityNoticeView(
                    title: "Masquage par defaut",
                    message: "Le contenu sensible reste masque jusqu'a une action explicite de revelation."
                )
                SecurityNoticeView(
                    title: "Export controle",
                    message: includesSensitiveEntries ? "Le PDF et le pack d'urgence peuvent inclure des informations sensibles si cette option est activee." : "Le PDF et le pack d'urgence excluent les informations sensibles."
                )
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Aide & securite")
    }
}
