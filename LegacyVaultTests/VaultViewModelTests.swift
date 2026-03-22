import XCTest
import CryptoKit
@testable import LegacyVault

final class VaultViewModelTests: XCTestCase {
    @MainActor
    func testShareableEntriesCanIncludeSensitiveEntries() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)
        let repository = VaultRepository(store: store)

        try repository.createVault(name: "Legacy Vault", biometricsEnabled: true, shareSensitiveEntries: false)
        try repository.addEntry(VaultEntry(category: .identity, title: "Passeport", content: "secret", isSensitive: true))
        try repository.addEntry(VaultEntry(category: .contacts, title: "Contact", content: "public", isSensitive: false))

        let viewModel = VaultViewModel(repository: repository)

        XCTAssertEqual(viewModel.shareableEntriesCount(includeSensitiveEntries: false), 1)
        XCTAssertEqual(viewModel.shareableEntriesCount(includeSensitiveEntries: true), 2)
    }

    @MainActor
    func testExportPDFCanIncludeSensitiveEntries() throws {
        let baseDirectory = try makeTempDirectory()
        let key = SymmetricKey(size: .bits256)
        let cryptoService = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let store = EncryptedVaultStore(baseDirectoryURL: baseDirectory, cryptoService: cryptoService)
        let repository = VaultRepository(store: store)

        try repository.createVault(name: "Legacy Vault", biometricsEnabled: true, shareSensitiveEntries: false)
        try repository.addEntry(VaultEntry(category: .identity, title: "Passeport", content: "secret", isSensitive: true))

        let viewModel = VaultViewModel(repository: repository)
        let url = try XCTUnwrap(viewModel.exportPDF(includeSensitiveEntries: true))

        XCTAssertTrue(FileManager.default.fileExists(atPath: url.path))
    }
}
