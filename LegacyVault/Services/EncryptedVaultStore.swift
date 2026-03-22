import Foundation

enum EncryptedVaultStoreError: Error, LocalizedError {
    case fileNotFound
    case corruptedFile
    case encodingFailed
    case decodingFailed
    case writeFailed

    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Aucun coffre trouve."
        case .corruptedFile:
            return "Le fichier du coffre est corrompu."
        case .encodingFailed:
            return "Encodage du coffre impossible."
        case .decodingFailed:
            return "Decodage du coffre impossible."
        case .writeFailed:
            return "Ecriture du coffre impossible."
        }
    }
}

final class EncryptedVaultStore {
    private let cryptoService: CryptoService
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder
    private let fileManager: FileManager
    private let baseDirectoryURL: URL?
    private let fileName = "vault.dat"

    init(
        baseDirectoryURL: URL? = nil,
        cryptoService: CryptoService = CryptoService(),
        fileManager: FileManager = .default
    ) {
        self.baseDirectoryURL = baseDirectoryURL
        self.cryptoService = cryptoService
        self.fileManager = fileManager

        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.sortedKeys]
        self.encoder = encoder

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        self.decoder = decoder
    }

    func save(vault: Vault) throws {
        let url = try vaultFileURL()

        let plainData: Data
        do {
            plainData = try encoder.encode(vault)
        } catch {
            throw EncryptedVaultStoreError.encodingFailed
        }

        let encryptedData: Data
        do {
            encryptedData = try cryptoService.encrypt(data: plainData)
        } catch {
            throw error
        }

        do {
            try encryptedData.write(to: url, options: .atomic)
        } catch {
            throw EncryptedVaultStoreError.writeFailed
        }
    }

    func load() throws -> Vault {
        let url = try vaultFileURL()

        guard fileManager.fileExists(atPath: url.path) else {
            throw EncryptedVaultStoreError.fileNotFound
        }

        let encryptedData: Data
        do {
            encryptedData = try Data(contentsOf: url)
        } catch {
            throw EncryptedVaultStoreError.corruptedFile
        }

        let decryptedData: Data
        do {
            decryptedData = try cryptoService.decrypt(data: encryptedData)
        } catch {
            throw EncryptedVaultStoreError.corruptedFile
        }

        do {
            return try decoder.decode(Vault.self, from: decryptedData)
        } catch {
            throw EncryptedVaultStoreError.decodingFailed
        }
    }

    func exists() throws -> Bool {
        let url = try vaultFileURL()
        return fileManager.fileExists(atPath: url.path)
    }

    func deleteVaultFile() throws {
        let url = try vaultFileURL()
        if fileManager.fileExists(atPath: url.path) {
            try fileManager.removeItem(at: url)
        }
    }

    private func vaultFileURL() throws -> URL {
        var directory: URL
        if let baseDirectoryURL {
            directory = baseDirectoryURL.appendingPathComponent("LegacyVault", isDirectory: true)
        } else {
            let appSupport = try fileManager.url(
                for: .applicationSupportDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: true
            )
            directory = appSupport.appendingPathComponent("LegacyVault", isDirectory: true)
        }

        if !fileManager.fileExists(atPath: directory.path) {
            try fileManager.createDirectory(at: directory, withIntermediateDirectories: true)
            var values = URLResourceValues()
            values.isExcludedFromBackup = true
            try directory.setResourceValues(values)
        }

        return directory.appendingPathComponent(fileName)
    }
}
