import Foundation

public class CodeSigner {
    private let identity: SecIdentity
    public init(p12URL: URL, password: String) throws {
        let data = try Data(contentsOf: p12URL)
        
        self.identity = try PKCS12.extractIdentity(fromP12Bytes: data, password: password)
    }
    
    public func signAppBundle(at: URL) async throws {
        // stub
    }
    
    public func signBinary(at: URL) async throws {
        // stub
    }
}