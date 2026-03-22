import SwiftUI

struct PDFExportView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @State private var shareItem: ShareableFile?
    @State private var exportError: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Exportation")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Exporter le plan d'action")
                            .font(.title2.bold())
                        Text("Preparez un document recapitulatif pour vos beneficiaires, sans jamais exposer les donnees sensibles.")
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Ce PDF contiendra")
                            .font(.headline)

                        if vaultViewModel.nonSensitiveEntries.isEmpty {
                            Text("Aucune entree non sensible disponible.")
                                .foregroundStyle(.secondary)
                        } else {
                            VStack(alignment: .leading, spacing: 10) {
                                ForEach(vaultViewModel.nonSensitiveEntries) { entry in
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
                    title: "Engagement de confidentialite",
                    message: "Ce PDF ne contiendra aucune donnee sensible et peut etre partage en toute conscience."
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
                .disabled(vaultViewModel.nonSensitiveEntries.isEmpty)
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Exportation")
        .sheet(item: $shareItem) { item in
            ShareSheet(items: [item.url])
        }
    }

    private func generatePDF() {
        exportError = nil
        guard let url = vaultViewModel.exportPDF() else {
            exportError = vaultViewModel.errorMessage
            return
        }
        shareItem = ShareableFile(url: url)
    }
}
