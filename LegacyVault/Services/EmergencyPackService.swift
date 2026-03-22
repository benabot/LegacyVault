import Foundation

enum EmergencyPackServiceError: Error, LocalizedError {
    case importFailed
    case exportFailed

    var errorDescription: String? {
        switch self {
        case .importFailed:
            return "Import du pack urgence impossible."
        case .exportFailed:
            return "Export du pack urgence impossible."
        }
    }
}

struct EmergencyPackService {
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    init() {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.sortedKeys, .prettyPrinted]
        self.encoder = encoder

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        self.decoder = decoder
    }

    func exportPack(vault: Vault, includeSensitiveEntries: Bool = false) throws -> URL {
        let code = Self.makeCode()
        let pack = EmergencyPack(
            sourceVaultName: vault.metadata.vaultName,
            code: code,
            entries: includeSensitiveEntries ? vault.entries : vault.entries.filter { !$0.isSensitive }
        )

        let data: Data
        do {
            data = try encoder.encode(pack)
        } catch {
            throw EmergencyPackServiceError.exportFailed
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("LegacyVault-Emergency-\(code).lvp")

        do {
            try data.write(to: url, options: .atomic)
            return url
        } catch {
            throw EmergencyPackServiceError.exportFailed
        }
    }

    func importPack(from url: URL) throws -> EmergencyPack {
        do {
            let data = try Data(contentsOf: url)
            return try decoder.decode(EmergencyPack.self, from: data)
        } catch {
            throw EmergencyPackServiceError.importFailed
        }
    }

    private static func makeCode() -> String {
        String(format: "%06d", Int.random(in: 0...999_999))
    }
}
