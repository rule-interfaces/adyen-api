import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("publicKey")
        public var publicKey: String
        @Named("publicKeyExpiryDate")
        public var publicKeyExpiryDate: String

        public init(publicKey: String, publicKeyExpiryDate: String) {
            self.publicKey = publicKey
            self.publicKeyExpiryDate = publicKeyExpiryDate
        }
    }
}
