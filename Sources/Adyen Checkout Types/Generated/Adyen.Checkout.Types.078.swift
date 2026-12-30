import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalTokenDetails: Hashable, Sendable, JSON.Coded {
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String
        public let subtype: Adyen.Checkout.ExternalTokenDetails.Subtype
        public let type: Adyen.Checkout.ExternalTokenDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("holderName")
        public var holderName: String?
        public var number: String?
        @Named("storeClickToPayProfile")
        public var storeClickToPayProfile: Bool?

        public init(
            storedPaymentMethodId: String,
            checkoutAttemptId: String? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            holderName: String? = nil,
            number: String? = nil,
            storeClickToPayProfile: Bool? = nil
        ) {
            self.storedPaymentMethodId = storedPaymentMethodId
            self.checkoutAttemptId = checkoutAttemptId
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.holderName = holderName
            self.number = number
            self.storeClickToPayProfile = storeClickToPayProfile
            self.subtype = .hilton
            self.type = .externalToken
        }

        private init(
            storedPaymentMethodId: String,
            subtype: Adyen.Checkout.ExternalTokenDetails.Subtype,
            type: Adyen.Checkout.ExternalTokenDetails.TypeValue,
            checkoutAttemptId: String?,
            expiryMonth: String?,
            expiryYear: String?,
            holderName: String?,
            number: String?,
            storeClickToPayProfile: Bool?
        ) {
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.holderName = holderName
            self.number = number
            self.storeClickToPayProfile = storeClickToPayProfile
        }
    }
}

extension Adyen.Checkout.ExternalTokenDetails.Subtype {
    public var description: String { rawValue }
}

extension Adyen.Checkout.ExternalTokenDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.ExternalTokenDetails {
    public enum Subtype: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hilton
    }
}

extension Adyen.Checkout.ExternalTokenDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalToken
    }
}

extension Adyen.Checkout.ExternalTokenDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "checkoutAttemptId": checkoutAttemptId as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "holderName": holderName as Any,
                "number": number.map { _ in "hidden" } as Any,
                "storeClickToPayProfile": storeClickToPayProfile as Any,
            ],
            displayStyle: .struct
        )
    }
}
