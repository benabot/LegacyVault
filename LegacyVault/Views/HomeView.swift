import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel

    @State private var activeSheet: HomeSheet?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Accueil")

                VaultCardView(
                    vaultName: vaultViewModel.vaultName,
                    totalEntriesCount: vaultViewModel.totalEntriesCount,
                    shareableEntriesCount: vaultViewModel.shareableEntriesCount,
                    includesSensitiveEntries: vaultViewModel.shareSensitiveEntriesEnabled,
                    updatedAt: vaultViewModel.vault.metadata.updatedAt
                )

                Button {
                    activeSheet = .newEntry
                } label: {
                    HStack(spacing: 14) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Ajouter une entrée")
                                .font(.headline)
                            Text("Sécurisez un nouveau document")
                                .font(.footnote)
                                .foregroundStyle(.white.opacity(0.86))
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.footnote.weight(.semibold))
                    }
                    .foregroundStyle(.white)
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.indigo, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .shadow(color: Color.indigo.opacity(0.25), radius: 18, x: 0, y: 10)
                }
                .buttonStyle(.plain)

                LegacySectionHeader("Raccourcis")

                VStack(spacing: 12) {
                    NavigationLink {
                        EntryListView()
                    } label: {
                        shortcutCard(
                            title: "Voir les entrées",
                            subtitle: "Parcourir et filtrer le coffre",
                            systemImage: "text.justify.left"
                        )
                    }

                    Button {
                        activeSheet = .pdfExport
                    } label: {
                        shortcutCard(
                            title: "Exporter le PDF",
                            subtitle: vaultViewModel.shareSensitiveEntriesEnabled ? "Avec donnees sensibles incluses" : "Sans aucun secret",
                            systemImage: "doc.richtext"
                        )
                    }

                    Button {
                        activeSheet = .packManager
                    } label: {
                        shortcutCard(
                            title: "Pack d'urgence",
                            subtitle: vaultViewModel.shareSensitiveEntriesEnabled ? "Pack partageable complet" : "Uniquement les donnees non sensibles",
                            systemImage: "shippingbox"
                        )
                    }
                }

                LegacySectionHeader("Securite")

                SecurityNoticeView(
                    title: "Tout reste sur votre iPhone",
                    message: vaultViewModel.shareSensitiveEntriesEnabled
                        ? "Le coffre est chiffre localement. Les exports peuvent inclure les donnees sensibles si vous avez active ce choix."
                        : "Le coffre est chiffre localement. Le PDF et le pack d'urgence n'exposent jamais de donnees sensibles."
                )
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Accueil")
        .sheet(item: $activeSheet) { sheet in
            switch sheet {
            case .newEntry:
                NavigationStack {
                    EntryDetailView(entry: nil, showsDismissButton: true)
                }
            case .pdfExport:
                NavigationStack {
                    PDFExportView(showsDismissButton: true)
                }
            case .packManager:
                NavigationStack {
                    EmergencyPackView(showsDismissButton: true)
                }
            }
        }
    }

    @ViewBuilder
    private func shortcutCard(title: String, subtitle: String, systemImage: String) -> some View {
        LegacyCard {
            HStack(spacing: 14) {
                Image(systemName: systemImage)
                    .font(.headline)
                    .foregroundStyle(.indigo)
                    .frame(width: 42, height: 42)
                    .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private enum HomeSheet: Identifiable {
    case newEntry
    case pdfExport
    case packManager

    var id: String {
        switch self {
        case .newEntry: return "newEntry"
        case .pdfExport: return "pdfExport"
        case .packManager: return "packManager"
        }
    }
}
