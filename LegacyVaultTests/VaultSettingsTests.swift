import XCTest
@testable import LegacyVault

final class VaultSettingsTests: XCTestCase {
    func testDecodesLegacySettingsWithoutSensitiveSharingFlag() throws {
        let legacyJSON = """
        {
            "biometricsEnabled": true,
            "autoLockSeconds": 300
        }
        """
        let data = Data(legacyJSON.utf8)

        let settings = try JSONDecoder().decode(VaultSettings.self, from: data)

        XCTAssertTrue(settings.biometricsEnabled)
        XCTAssertEqual(settings.autoLockSeconds, 300)
        XCTAssertFalse(settings.shareSensitiveEntries)
    }
}
