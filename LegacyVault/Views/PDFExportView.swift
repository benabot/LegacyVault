import SwiftUI

struct PDFExportView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @State private var shareItem: ShareableFile?
    @State private var exportError: String?
    @State private var includeSensitiveEntries = false
    let showsDismissButton: Bool

    init(showsDismissButton: Bool = false) {
        self.showsDismissButton = showsDismissButton
    }

    private var exportEntries: [VaultEntry] {
        vaultViewModel.shareableEntries(includeSensitiveEntries: includeSensitiveEntries)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Exportation")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Exporter le plan d'action")
                            .font(.title2.bold())
                        Text("Preparez un document recapitulatif pour vos beneficiaires. Vous choisissez ici si le PDF inclut aussi les donnees sensibles.")
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Choix du contenu")
                            .font(.headline)

                        Toggle("Inclure les donnees sensibles dans ce PDF", isOn: $includeSensitiveEntries)
                            .font(.body.weight(.medium))

                        Text("Le reglage global est \(vaultViewModel.shareSensitiveEntriesEnabled ? "activé" : "désactivé") par défaut, mais vous pouvez le changer pour cet export uniquement.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Ce PDF contiendra")
                            .font(.headline)

                        if exportEntries.isEmpty {
                            Text(includeSensitiveEntries ? "Aucune entree disponible." : "Aucune entree non sensible disponible.")
                                .foregroundStyle(.secondary)
                        } else {
                            VStack(alignment: .leading, spacing: 10) {
                                ForEach(exportEntries) { entry in
                                    HStack {
                                        Image(systemName: entry.category.symbolName)
                                            .foregroundStyle(.indigo)
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(entry.displayTitle)
                                                .font(.subheadline.weight(.semibold))
                                            Text(entry.category.rawValue)
                                                .font(.footnote)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                    }
                                }
                            }
                        }
                    }
                }

                SecurityNoticeView(
                    title: includeSensitiveEntries ? "Partage controle" : "Engagement de confidentialite",
                    message: includeSensitiveEntries ? "Ce PDF inclut des donnees sensibles. Verifiez votre destinataire avant de le partager." : "Ce PDF ne contiendra aucune donnee sensible et peut etre partage en toute conscience."
                )

                if let exportError {
                    Text(exportError)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                Button {
                    generatePDF()
                } label: {
                    Text("Generer et partager")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)
                .disabled(exportEntries.isEmpty)
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Exportation")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if showsDismissButton {
                ToolbarItem(placement: .topBarLeading) {
                    LegacyDismissButton()
                }
            }
        }
        .sheet(item: $shareItem) { item in
            ShareSheet(items: [item.url])
        }
        .onAppear {
            includeSensitiveEntries = vaultViewModel.shareSensitiveEntriesEnabled
        }
    }

    private func generatePDF() {
        exportError = nil
        guard let url = vaultViewModel.exportPDF(includeSensitiveEntries: includeSensitiveEntries) else {
            exportError = vaultViewModel.errorMessage
            return
        }
        shareItem = ShareableFile(url: url)
    }
}
