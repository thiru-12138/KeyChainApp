//
//  KeyChainModel.swift
//  KeyChainApp
//
//  Created by Thirumalai Ganesh G on 21/11/25.
//

import Foundation
import Security

struct KeyChainModel {
    
    static func saveToKeyCahin(key: String, value: String) -> Bool {
        let data = value.data(using: .utf8)!
        
        let query : [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        //delete existing value
        SecItemDelete(query as CFDictionary)
        
        //add new value
        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
    }
    
    static func getFromKeyChain(key: String) -> String? {
        let query : [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var item: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        
        if status == errSecSuccess, let data = item as? Data {
            return String(data: data, encoding: .utf8)
        }
        
        return nil
    }
    
    static func deleteKeyChain(key: String) -> Bool {
        let query : [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        
        return status == errSecSuccess
    }
}
