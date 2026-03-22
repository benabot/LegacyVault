import SwiftUI
import UniformTypeIdentifiers

struct EmergencyPackView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @State private var shareItem: ShareableFile?
    @State private var isImporterPresented = false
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
                LegacySectionHeader("Pack d'urgence")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Pack d'urgence")
                            .font(.title2.bold())
                        Text("Compilez ou importez un pack chiffré. Vous choisissez ici si le pack inclut aussi les donnees sensibles.")
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Choix du contenu")
                            .font(.headline)

                        Toggle("Inclure les donnees sensibles dans ce pack", isOn: $includeSensitiveEntries)
                            .font(.body.weight(.medium))

                        Text("Le reglage global proposé par défaut est \(vaultViewModel.shareSensitiveEntriesEnabled ? "activé" : "désactivé"), mais vous pouvez le changer pour ce pack uniquement.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Contenu actuel")
                            .font(.headline)

                        if exportEntries.isEmpty {
                            Text(includeSensitiveEntries ? "Aucune entree a inclure pour le moment." : "Aucune entree non sensible a inclure pour le moment.")
                                .foregroundStyle(.secondary)
                        } else {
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

                SecurityNoticeView(
                    title: includeSensitiveEntries ? "Partage controle" : "Securite de bout en bout",
                    message: includeSensitiveEntries ? "Le pack d'urgence inclut des donnees sensibles. Partagez-le uniquement avec une personne de confiance." : "Les donnees sensibles sont exclues du pack d'urgence. Le fichier peut etre partage puis reimporte localement."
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
                    .disabled(exportEntries.isEmpty)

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
        .onAppear {
            includeSensitiveEntries = vaultViewModel.shareSensitiveEntriesEnabled
        }
    }

    private func generatePack() {
        exportError = nil
        guard let url = vaultViewModel.exportEmergencyPack(includeSensitiveEntries: includeSensitiveEntries) else {
            exportError = vaultViewModel.errorMessage
            return
        }
        shareItem = ShareableFile(url: url)
    }
}
