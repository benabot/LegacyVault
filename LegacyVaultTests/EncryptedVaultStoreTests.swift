import XCTest
import CryptoKit
@testable import LegacyVault

final class EncryptedVaultStoreTests: XCTestCase {
    func testSaveAndLoadRoundTrip() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)

        let now = Date(timeIntervalSince1970: 1_700_000_000)
        let vault = Vault(
            metadata: VaultMetadata(schemaVersion: 1, vaultName: "Legacy Vault", createdAt: now, updatedAt: now),
            settings: VaultSettings(biometricsEnabled: true, autoLockSeconds: 60),
            entries: [
                VaultEntry(category: .banking, title: "Compte courant", content: "IBAN", isSensitive: false, createdAt: now, updatedAt: now)
            ]
        )

        try store.save(vault: vault)
        XCTAssertTrue(try store.exists())

        let loaded = try store.load()
        XCTAssertEqual(loaded, vault)
    }

    func testDeleteVaultFileRemovesStoredData() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)

        let vault = Vault()
        try store.save(vault: vault)
        XCTAssertTrue(try store.exists())

        try store.deleteVaultFile()
        XCTAssertFalse(try store.exists())
    }
}
