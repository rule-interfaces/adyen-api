import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentRevealResponse: Hashable, Sendable, JSON.Coded {
        @Named("encryptedData")
        public var encryptedData: String

        public init(encryptedData: String) {
            self.encryptedData = encryptedData
        }
    }
}

extension Adyen.Configuration.PaymentInstrumentRevealResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "encryptedData": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
