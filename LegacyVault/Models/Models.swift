import Foundation

enum EntryCategory: String, Codable, CaseIterable, Identifiable {
    case identity = "Identite"
    case banking = "Banque"
    case insurance = "Assurance"
    case housing = "Logement"
    case contacts = "Contacts"
    case notes = "Notes"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .identity: return "person.text.rectangle"
        case .banking: return "building.columns"
        case .insurance: return "shield.lefthalf.filled"
        case .housing: return "house"
        case .contacts: return "person.2"
        case .notes: return "note.text"
        }
    }
}

struct VaultEntry: Identifiable, Codable, Hashable {
    var id: UUID
    var category: EntryCategory
    var title: String
    var content: String
    var isSensitive: Bool
    var createdAt: Date
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        category: EntryCategory,
        title: String,
        content: String,
        isSensitive: Bool = true,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.category = category
        self.title = title
        self.content = content
        self.isSensitive = isSensitive
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }

    var displayTitle: String {
        title.isEmpty ? "Sans titre" : title
    }

    var previewText: String {
        guard !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return "Aucun contenu"
        }
        return isSensitive ? "Contenu masqué" : content
    }
}

struct VaultSettings: Codable, Hashable {
    var biometricsEnabled: Bool
    var autoLockSeconds: Int
    var shareSensitiveEntries: Bool

    init(
        biometricsEnabled: Bool = true,
        autoLockSeconds: Int = 60,
        shareSensitiveEntries: Bool = false
    ) {
        self.biometricsEnabled = biometricsEnabled
        self.autoLockSeconds = autoLockSeconds
        self.shareSensitiveEntries = shareSensitiveEntries
    }

    enum CodingKeys: String, CodingKey {
        case biometricsEnabled
        case autoLockSeconds
        case shareSensitiveEntries
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        biometricsEnabled = try container.decodeIfPresent(Bool.self, forKey: .biometricsEnabled) ?? true
        autoLockSeconds = try container.decodeIfPresent(Int.self, forKey: .autoLockSeconds) ?? 60
        shareSensitiveEntries = try container.decodeIfPresent(Bool.self, forKey: .shareSensitiveEntries) ?? false
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(biometricsEnabled, forKey: .biometricsEnabled)
        try container.encode(autoLockSeconds, forKey: .autoLockSeconds)
        try container.encode(shareSensitiveEntries, forKey: .shareSensitiveEntries)
    }

    var autoLockLabel: String {
        switch autoLockSeconds {
        case 0: return "Immediat"
        case 60: return "1 min"
        case 300: return "5 min"
        default: return "\(autoLockSeconds / 60) min"
        }
    }
}

struct VaultMetadata: Codable, Hashable {
    var schemaVersion: Int
    var vaultName: String
    var createdAt: Date
    var updatedAt: Date

    init(
        schemaVersion: Int = 1,
        vaultName: String = "Legacy Vault",
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.schemaVersion = schemaVersion
        self.vaultName = vaultName
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}

struct Vault: Codable, Hashable {
    var metadata: VaultMetadata
    var settings: VaultSettings
    var entries: [VaultEntry]

    init(
        metadata: VaultMetadata = VaultMetadata(),
        settings: VaultSettings = VaultSettings(),
        entries: [VaultEntry] = []
    ) {
        self.metadata = metadata
        self.settings = settings
        self.entries = entries
    }
}

struct EmergencyPack: Codable, Hashable {
    var schemaVersion: Int
    var exportedAt: Date
    var sourceVaultName: String
    var code: String
    var entries: [VaultEntry]

    init(
        schemaVersion: Int = 1,
        exportedAt: Date = Date(),
        sourceVaultName: String,
        code: String,
        entries: [VaultEntry]
    ) {
        self.schemaVersion = schemaVersion
        self.exportedAt = exportedAt
        self.sourceVaultName = sourceVaultName
        self.code = code
        self.entries = entries
    }
}
