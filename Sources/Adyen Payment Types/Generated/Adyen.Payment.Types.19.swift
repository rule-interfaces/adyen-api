import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureRemoteCommerceCheckoutData: Hashable, Sendable, JSON.Coded {
        @Named("checkoutPayload")
        public var checkoutPayload: String?
        @Named("correlationId")
        public var correlationId: String?
        public var cvc: String?
        @Named("digitalCardId")
        public var digitalCardId: String?
        public var scheme: Adyen.Payment.SecureRemoteCommerceCheckoutData.Scheme?
        @Named("tokenReference")
        public var tokenReference: String?

        public init(
            checkoutPayload: String? = nil,
            correlationId: String? = nil,
            cvc: String? = nil,
            digitalCardId: String? = nil,
            scheme: Adyen.Payment.SecureRemoteCommerceCheckoutData.Scheme? = nil,
            tokenReference: String? = nil
        ) {
            self.checkoutPayload = checkoutPayload
            self.correlationId = correlationId
            self.cvc = cvc
            self.digitalCardId = digitalCardId
            self.scheme = scheme
            self.tokenReference = tokenReference
        }
    }
}

extension Adyen.Payment.SecureRemoteCommerceCheckoutData.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mc": .mc
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mc: "mc"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.SecureRemoteCommerceCheckoutData {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mc
        case visa
        case other(String)
    }
}

extension Adyen.Payment.SecureRemoteCommerceCheckoutData: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "checkoutPayload": checkoutPayload as Any,
                "correlationId": correlationId as Any,
                "cvc": cvc.map { _ in "hidden" } as Any,
                "digitalCardId": digitalCardId as Any,
                "scheme": scheme as Any,
                "tokenReference": tokenReference as Any,
            ],
            displayStyle: .struct
        )
    }
}
