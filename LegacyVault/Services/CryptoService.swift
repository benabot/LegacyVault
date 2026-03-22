import Foundation
import CryptoKit

enum CryptoServiceError: Error, LocalizedError {
    case invalidCombinedRepresentation
    case encryptionFailed
    case decryptionFailed

    var errorDescription: String? {
        switch self {
        case .invalidCombinedRepresentation:
            return "Format de donnees chiffre invalide."
        case .encryptionFailed:
            return "Echec du chiffrement."
        case .decryptionFailed:
            return "Echec du dechiffrement."
        }
    }
}

struct CryptoService {
    let keyProvider: MasterKeyProviding

    init(keyProvider: MasterKeyProviding = KeychainStore()) {
        self.keyProvider = keyProvider
    }

    func encrypt(data: Data) throws -> Data {
        let key = try keyProvider.getOrCreateMasterKey()

        do {
            let sealedBox = try AES.GCM.seal(data, using: key)
            guard let combined = sealedBox.combined else {
                throw CryptoServiceError.invalidCombinedRepresentation
            }
            return combined
        } catch let error as CryptoServiceError {
            throw error
        } catch {
            throw CryptoServiceError.encryptionFailed
        }
    }

    func decrypt(data: Data) throws -> Data {
        let key = try keyProvider.getOrCreateMasterKey()

        do {
            let box = try AES.GCM.SealedBox(combined: data)
            return try AES.GCM.open(box, using: key)
        } catch let error as CryptoServiceError {
            throw error
        } catch {
            throw CryptoServiceError.decryptionFailed
        }
    }
}
