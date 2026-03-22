import XCTest
import CryptoKit
@testable import LegacyVault

final class CryptoServiceTests: XCTestCase {
    func testEncryptDecryptRoundTrip() throws {
        let key = SymmetricKey(size: .bits256)
        let service = CryptoService(keyProvider: FixedMasterKeyProvider(key: key))
        let payload = Data("legacy-vault".utf8)

        let encrypted = try service.encrypt(data: payload)
        XCTAssertNotEqual(encrypted, payload)

        let decrypted = try service.decrypt(data: encrypted)
        XCTAssertEqual(decrypted, payload)
    }

    func testDecryptWithWrongKeyThrows() throws {
        let payload = Data("legacy-vault".utf8)
        let goodKey = SymmetricKey(size: .bits256)
        let badKey = SymmetricKey(size: .bits256)

        let encryptingService = CryptoService(keyProvider: FixedMasterKeyProvider(key: goodKey))
        let decryptingService = CryptoService(keyProvider: FixedMasterKeyProvider(key: badKey))

        let encrypted = try encryptingService.encrypt(data: payload)

        XCTAssertThrowsError(try decryptingService.decrypt(data: encrypted))
    }
}
