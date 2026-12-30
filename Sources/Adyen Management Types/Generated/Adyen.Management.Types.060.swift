import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateHmacKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("hmacKey")
        public var hmacKey: String

        public init(hmacKey: String) {
            self.hmacKey = hmacKey
        }
    }
}

extension Adyen.Management.GenerateHmacKeyResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "hmacKey": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
