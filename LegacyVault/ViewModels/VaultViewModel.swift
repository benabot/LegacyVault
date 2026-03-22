import Foundation
import Combine

@MainActor
final class VaultViewModel: ObservableObject {
    @Published private(set) var vault: Vault = Vault()
    @Published var searchText: String = ""
    @Published var selectedCategory: EntryCategory? = nil
    @Published var errorMessage: String?
    @Published var importedEmergencyPack: EmergencyPack?

    let repository: VaultRepository
    private let pdfExportService: PDFExportService
    private let emergencyPackService: EmergencyPackService

    init(
        repository: VaultRepository? = nil,
        pdfExportService: PDFExportService? = nil,
        emergencyPackService: EmergencyPackService? = nil
    ) {
        self.repository = repository ?? VaultRepository()
        self.pdfExportService = pdfExportService ?? PDFExportService()
        self.emergencyPackService = emergencyPackService ?? EmergencyPackService()
        self.vault = self.repository.vault
    }

    var vaultName: String {
        vault.metadata.vaultName
    }

    var entries: [VaultEntry] {
        repository.filteredEntries(searchText: searchText, category: selectedCategory)
    }

    var allEntries: [VaultEntry] {
        repository.entries
    }

    var nonSensitiveEntries: [VaultEntry] {
        repository.nonSensitiveEntries()
    }

    var totalEntriesCount: Int {
        vault.entries.count
    }

    var nonSensitiveEntriesCount: Int {
        nonSensitiveEntries.count
    }

    var sensitiveEntriesCount: Int {
        max(totalEntriesCount - nonSensitiveEntriesCount, 0)
    }

    func vaultExists() -> Bool {
        repository.vaultExists()
    }

    func loadVault() {
        do {
            try repository.loadVault()
            refreshVault()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func createVault(name: String, biometricsEnabled: Bool) {
        do {
            try repository.createVault(name: name, biometricsEnabled: biometricsEnabled)
            refreshVault()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func updateVaultName(_ name: String) {
        do {
            try repository.updateVaultName(name)
            refreshVault()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func updateSettings(_ settings: VaultSettings) {
        do {
            try repository.updateSettings(settings)
            refreshVault()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func saveEntry(_ entry: VaultEntry) {
        do {
            try repository.updateEntry(entry)
            refreshVault()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deleteEntry(_ entry: VaultEntry) {
        do {
            try repository.deleteEntry(entry)
            refreshVault()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func entry(with id: UUID) -> VaultEntry? {
        repository.entry(with: id)
    }

    func exportPDF() -> URL? {
        do {
            return try pdfExportService.exportPlanPDF(
                vaultName: vault.metadata.vaultName,
                entries: repository.entries
            )
        } catch {
            errorMessage = error.localizedDescription
            return nil
        }
    }

    func exportEmergencyPack() -> URL? {
        do {
            return try emergencyPackService.exportPack(vault: vault)
        } catch {
            errorMessage = error.localizedDescription
            return nil
        }
    }

    func importEmergencyPack(from url: URL) {
        do {
            importedEmergencyPack = try emergencyPackService.importPack(from: url)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func defaultEntry(category: EntryCategory = .identity) -> VaultEntry {
        VaultEntry(category: category, title: "", content: "", isSensitive: true)
    }

    private func refreshVault() {
        vault = repository.vault
    }
}
