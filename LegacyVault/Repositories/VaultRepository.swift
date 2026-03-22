import Foundation
import Combine

@MainActor
final class VaultRepository: ObservableObject {
    @Published private(set) var vault: Vault = Vault()

    private let store: EncryptedVaultStore

    init(store: EncryptedVaultStore? = nil) {
        self.store = store ?? EncryptedVaultStore()
    }

    var entries: [VaultEntry] {
        vault.entries.sorted { $0.updatedAt > $1.updatedAt }
    }

    func vaultExists() -> Bool {
        (try? store.exists()) ?? false
    }

    func createVault(name: String, biometricsEnabled: Bool, shareSensitiveEntries: Bool = false) throws {
        let now = Date()
        vault = Vault(
            metadata: VaultMetadata(
                schemaVersion: 1,
                vaultName: name.isEmpty ? "Legacy Vault" : name,
                createdAt: now,
                updatedAt: now
            ),
            settings: VaultSettings(
                biometricsEnabled: biometricsEnabled,
                autoLockSeconds: 60,
                shareSensitiveEntries: shareSensitiveEntries
            ),
            entries: []
        )
        try saveVault()
    }

    func loadVault() throws {
        vault = try store.load()
    }

    func saveVault() throws {
        vault.metadata.updatedAt = Date()
        try store.save(vault: vault)
    }

    func updateVaultName(_ name: String) throws {
        vault.metadata.vaultName = name.isEmpty ? "Legacy Vault" : name
        try saveVault()
    }

    func updateSettings(_ settings: VaultSettings) throws {
        vault.settings = settings
        try saveVault()
    }

    func addEntry(_ entry: VaultEntry) throws {
        vault.entries.append(entry)
        try saveVault()
    }

    func updateEntry(_ updated: VaultEntry) throws {
        if let index = vault.entries.firstIndex(where: { $0.id == updated.id }) {
            vault.entries[index] = updated
        } else {
            vault.entries.append(updated)
        }
        try saveVault()
    }

    func deleteEntry(_ entry: VaultEntry) throws {
        vault.entries.removeAll { $0.id == entry.id }
        try saveVault()
    }

    func entry(with id: UUID) -> VaultEntry? {
        entries.first(where: { $0.id == id })
    }

    func nonSensitiveEntries() -> [VaultEntry] {
        entries.filter { !$0.isSensitive }
    }

    func shareableEntries(includeSensitiveEntries: Bool) -> [VaultEntry] {
        includeSensitiveEntries ? entries : nonSensitiveEntries()
    }

    func filteredEntries(searchText: String, category: EntryCategory?) -> [VaultEntry] {
        let trimmedText = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        return entries.filter { entry in
            let categoryMatch = category == nil || entry.category == category

            guard !trimmedText.isEmpty else {
                return categoryMatch
            }

            let searchMatch =
                entry.title.localizedCaseInsensitiveContains(trimmedText) ||
                entry.content.localizedCaseInsensitiveContains(trimmedText) ||
                entry.category.rawValue.localizedCaseInsensitiveContains(trimmedText)

            return categoryMatch && searchMatch
        }
    }
}
