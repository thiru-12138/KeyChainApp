//
//  AES256Crypto.swift
//  TestApp
//
//  Created by Thirumalai Ganesh G on 23/01/26.
//

import CryptoKit
import Foundation

struct AES256Crypto {

    // MARK: - Key generation (256-bit)
//    static func generateKey() -> SymmetricKey {
//        return SymmetricKey(size: .bits256)
//    }
    static func getOrcreateKey() -> SymmetricKey {
        if let data = KeyChainManager.getFromKeyChain(key: keychainkey) {
            return SymmetricKey(data: data)
        } else {
            let newkey = SymmetricKey(size: .bits256)
            let _ = KeyChainManager.saveToKeyCahin(key: keychainkey, data: newkey.toData())
            return newkey
        }
    }

    // MARK: - Encrypt
    static func encrypt(
        _ text: String,
        using key: SymmetricKey
    ) throws -> Data {

        let data = Data(text.utf8)
        let sealedBox = try AES.GCM.seal(data, using: key)
        return sealedBox.combined!
    }

    // MARK: - Decrypt
    static func decrypt(
        _ encryptedData: Data,
        using key: SymmetricKey
    ) throws -> String {

        let sealedBox = try AES.GCM.SealedBox(combined: encryptedData)
        let decryptedData = try AES.GCM.open(sealedBox, using: key)
        return String(decoding: decryptedData, as: UTF8.self)
    }
}

// MARK: - SymmetricKey to Data
extension SymmetricKey {
    func toData() -> Data {
        withUnsafeBytes { Data($0) }
    }
}
