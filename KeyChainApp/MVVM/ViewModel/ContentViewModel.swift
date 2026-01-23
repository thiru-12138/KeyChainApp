//
//  ContentViewModel.swift
//  KeyChainApp
//
//  Created by Thirumalai Ganesh G on 23/01/26.
//

import Foundation
import Observation
import CryptoKit

@Observable
final class ContentViewModel {
    
    // MARK: - Encryption

    func encrypt(_ str: String) -> Data {
        let key = AES256Crypto.getOrcreateKey()
        do {
            let encrypted = try AES256Crypto.encrypt(str, using: key)
            return encrypted
        } catch {
            print("Crypto Error: ", error)
        }
        return Data()
    }
    
    // MARK: - Decryption

    func decrypt(_ data: Data) -> String {
        let key = AES256Crypto.getOrcreateKey()
        do {
            let decrypted = try AES256Crypto.decrypt(data, using: key)
            return decrypted
        } catch {
            print("Crypto Error: ", error)
        }
        return ""
    }
}
