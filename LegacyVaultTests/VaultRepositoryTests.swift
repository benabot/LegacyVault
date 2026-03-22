import XCTest
import CryptoKit
@testable import LegacyVault

final class VaultRepositoryTests: XCTestCase {
    @MainActor
    func testCreateSaveFilterAndDeleteEntries() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)
        let repository = VaultRepository(store: store)

        XCTAssertFalse(repository.vaultExists())

        try repository.createVault(name: "Legacy Vault", biometricsEnabled: true)
        XCTAssertTrue(repository.vaultExists())
        XCTAssertFalse(repository.vault.settings.shareSensitiveEntries)

        let sensitive = VaultEntry(category: .identity, title: "Passeport", content: "1234", isSensitive: true)
        let safe = VaultEntry(category: .banking, title: "Compte courant", content: "IBAN", isSensitive: false)

        try repository.addEntry(sensitive)
        try repository.addEntry(safe)

        XCTAssertEqual(repository.entries.count, 2)
        XCTAssertEqual(repository.nonSensitiveEntries().count, 1)
        XCTAssertEqual(repository.filteredEntries(searchText: "Compte", category: .banking).count, 1)

        var updatedSafe = safe
        updatedSafe.title = "Compte principal"
        try repository.updateEntry(updatedSafe)
        XCTAssertEqual(repository.entry(with: safe.id)?.title, "Compte principal")

        try repository.deleteEntry(sensitive)
        XCTAssertEqual(repository.entries.count, 1)

        let reloadedRepository = VaultRepository(store: store)
        try reloadedRepository.loadVault()
        XCTAssertEqual(reloadedRepository.entries.count, 1)
        XCTAssertEqual(reloadedRepository.entries.first?.title, "Compte principal")
    }

    @MainActor
    func testCreateVaultCanEnableSensitiveSharing() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)
        let repository = VaultRepository(store: store)

        try repository.createVault(name: "Legacy Vault", biometricsEnabled: false, shareSensitiveEntries: true)

        XCTAssertTrue(repository.vault.settings.shareSensitiveEntries)
    }
}
