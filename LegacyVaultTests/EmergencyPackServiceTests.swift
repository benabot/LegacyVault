import XCTest
import CryptoKit
@testable import LegacyVault

final class EmergencyPackServiceTests: XCTestCase {
    @MainActor
    func testExportPackCanIncludeSensitiveEntries() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)
        let repository = VaultRepository(store: store)

        try repository.createVault(name: "Legacy Vault", biometricsEnabled: true, shareSensitiveEntries: true)
        try repository.addEntry(VaultEntry(category: .identity, title: "Passeport", content: "secret", isSensitive: true))
        try repository.addEntry(VaultEntry(category: .contacts, title: "Contact", content: "public", isSensitive: false))

        let service = EmergencyPackService()
        let url = try service.exportPack(vault: repository.vault, includeSensitiveEntries: true)
        let data = try Data(contentsOf: url)

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let pack = try decoder.decode(EmergencyPack.self, from: data)

        XCTAssertEqual(pack.entries.count, 2)
        XCTAssertTrue(pack.entries.contains { $0.title == "Passeport" })
    }
}
