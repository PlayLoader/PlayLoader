import Security
import Foundation

extension OSStatus {
    func toString() -> String {
        let raw = SecCopyErrorMessageString(self, nil)
        guard let raw else { return "An unknown error occured (\(self))"}
        return raw as String
    }
}

struct PKCS12 {
    private init() {}
    
    static func extractIdentity(fromP12Bytes p12Bytes: Data, password: String) throws -> SecIdentity {
        let options = [
            kSecImportExportPassphrase as String: password
        ]
        
        var rawItems: CFArray?
        let status = SecPKCS12Import(
            p12Bytes as CFData,
            options as CFDictionary,
            &rawItems
        )
        
        guard status == errSecSuccess else { throw CodeSignerError.importFailed(status.toString()) }
        
        let items = rawItems! as! Array<Dictionary<String, Any>>
        let firstItem = items[0]
        
        let identity = firstItem[kSecImportItemIdentity as String] as! SecIdentity?
        
        guard let identity else { throw CodeSignerError.importFailed("Identity was nil") }
        
        return identity
    }
}