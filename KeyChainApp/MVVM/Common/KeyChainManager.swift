//
//  KeyChainManager.swift
//  KeyChainApp
//
//  Created by Thirumalai Ganesh G on 21/11/25.
//

import Foundation
import Security

var keychainkey = "com.keychainapp.aeskey"

struct KeyChainManager {
    
    // MARK: - Store in KeyChain

    static func saveToKeyCahin(
        key: String,
        data: Data
    ) -> Bool {
        //let data = value.data(using: .utf8)!
        
        let query : [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key,
            kSecValueData: data,
            kSecAttrAccessible: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]
        
        //delete existing value
        SecItemDelete(query as CFDictionary)
        
        //add new value
        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
    }
    
    // MARK: - Retrieve from KeyChain

    static func getFromKeyChain(
        key: String
    ) -> Data? {
        let query : [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key,
            kSecReturnData: true,
            kSecMatchLimit: kSecMatchLimitOne
        ]
        
        var item: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        
        if status == errSecSuccess, let data = item as? Data {
            return data //String(data: data, encoding: .utf8)
        }
        return nil
    }
    
    // MARK: - Delete data in KeyChain

    static func deleteKeyChain(
        key: String
    ) -> Bool {
        let query : [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess
    }
}
