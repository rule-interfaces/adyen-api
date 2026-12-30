public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentRevealInfo: Hashable, Sendable, JSON.Coded {
        public var cvc: String
        public var expiration: Adyen.Configuration.Expiry
        public var pan: String

        public init(cvc: String, expiration: Adyen.Configuration.Expiry, pan: String) {
            self.cvc = cvc
            self.expiration = expiration
            self.pan = pan
        }
    }
}

extension Adyen.Configuration.PaymentInstrumentRevealInfo: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cvc": "hidden",
                "expiration": expiration as Any,
                "pan": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
