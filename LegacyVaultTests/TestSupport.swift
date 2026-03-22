import Foundation
import CryptoKit
@testable import LegacyVault

struct FixedMasterKeyProvider: MasterKeyProviding {
    let key: SymmetricKey

    func getOrCreateMasterKey() throws -> SymmetricKey {
        key
    }
}

func makeTempDirectory(fileManager: FileManager = .default) throws -> URL {
    let directory = fileManager.temporaryDirectory
        .appendingPathComponent(UUID().uuidString, isDirectory: true)
    try fileManager.createDirectory(at: directory, withIntermediateDirectories: true)
    return directory
}
