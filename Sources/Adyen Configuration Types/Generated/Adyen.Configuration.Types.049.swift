import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevealPinResponse: Hashable, Sendable, JSON.Coded {
        @Named("encryptedPinBlock")
        public var encryptedPinBlock: String
        public var token: String

        public init(encryptedPinBlock: String, token: String) {
            self.encryptedPinBlock = encryptedPinBlock
            self.token = token
        }
    }
}

extension Adyen.Configuration.RevealPinResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "encryptedPinBlock": "hidden",
                "token": token as Any,
            ],
            displayStyle: .struct
        )
    }
}
