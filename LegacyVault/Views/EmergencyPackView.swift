import SwiftUI
import UniformTypeIdentifiers

struct EmergencyPackView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @State private var shareItem: ShareableFile?
    @State private var isImporterPresented = false
    @State private var exportError: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Pack d'urgence")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Pack d'urgence")
                            .font(.title2.bold())
                        Text("Compilez ou importez un pack chiffre contenant uniquement les donnees non sensibles.")
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Contenu actuel")
                            .font(.headline)

                        if vaultViewModel.nonSensitiveEntries.isEmpty {
                            Text("Aucune entree non sensible a inclure pour le moment.")
                                .foregroundStyle(.secondary)
                        } else {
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

                SecurityNoticeView(
                    title: "Securite de bout en bout",
                    message: "Les donnees sensibles sont exclues du pack d'urgence. Le fichier peut etre partage puis reimporte localement."
                )

                if let exportError {
                    Text(exportError)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                VStack(spacing: 12) {
                    Button {
                        generatePack()
                    } label: {
                        Text("Créer un pack")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)

                    Button {
                        isImporterPresented = true
                    } label: {
                        Text("Importer un pack")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(.indigo)
                }

                if let importedPack = vaultViewModel.importedEmergencyPack {
                    LegacyCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Pack importe")
                                .font(.headline)
                            Text(importedPack.sourceVaultName)
                                .font(.title3.weight(.semibold))
                            Text("Code \(importedPack.code)")
                                .font(.footnote)
                                .foregroundStyle(.secondary)

                            ForEach(importedPack.entries) { entry in
                                VaultEntryRow(entry: entry)
                                if entry.id != importedPack.entries.last?.id {
                                    Divider()
                                }
                            }
                        }
                    }
                }
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Pack d'urgence")
        .sheet(item: $shareItem) { item in
            ShareSheet(items: [item.url])
        }
        .fileImporter(
            isPresented: $isImporterPresented,
            allowedContentTypes: [UTType(filenameExtension: "lvp") ?? .data],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                guard let url = urls.first else { return }
                vaultViewModel.importEmergencyPack(from: url)
            case .failure(let error):
                exportError = error.localizedDescription
            }
        }
    }

    private func generatePack() {
        exportError = nil
        guard let url = vaultViewModel.exportEmergencyPack() else {
            exportError = vaultViewModel.errorMessage
            return
        }
        shareItem = ShareableFile(url: url)
    }
}
