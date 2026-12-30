import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutForwardRequestCard: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.CheckoutForwardRequestCard.TypeValue.scheme)
        public let type: Adyen.Checkout.CheckoutForwardRequestCard.TypeValue
        public var cvc: String?
        @Named("encryptedCardNumber")
        public var encryptedCardNumber: String?
        @Named("encryptedExpiryMonth")
        public var encryptedExpiryMonth: String?
        @Named("encryptedExpiryYear")
        public var encryptedExpiryYear: String?
        @Named("encryptedSecurityCode")
        public var encryptedSecurityCode: String?
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("holderName")
        public var holderName: String?
        public var number: String?

        public init(
            cvc: String? = nil,
            encryptedCardNumber: String? = nil,
            encryptedExpiryMonth: String? = nil,
            encryptedExpiryYear: String? = nil,
            encryptedSecurityCode: String? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            holderName: String? = nil,
            number: String? = nil
        ) {
            self.cvc = cvc
            self.encryptedCardNumber = encryptedCardNumber
            self.encryptedExpiryMonth = encryptedExpiryMonth
            self.encryptedExpiryYear = encryptedExpiryYear
            self.encryptedSecurityCode = encryptedSecurityCode
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.holderName = holderName
            self.number = number
            self.type = .scheme
        }

        private init(
            type: Adyen.Checkout.CheckoutForwardRequestCard.TypeValue,
            cvc: String?,
            encryptedCardNumber: String?,
            encryptedExpiryMonth: String?,
            encryptedExpiryYear: String?,
            encryptedSecurityCode: String?,
            expiryMonth: String?,
            expiryYear: String?,
            holderName: String?,
            number: String?
        ) {
            self.type = type
            self.cvc = cvc
            self.encryptedCardNumber = encryptedCardNumber
            self.encryptedExpiryMonth = encryptedExpiryMonth
            self.encryptedExpiryYear = encryptedExpiryYear
            self.encryptedSecurityCode = encryptedSecurityCode
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.holderName = holderName
            self.number = number
        }
    }
}

extension Adyen.Checkout.CheckoutForwardRequestCard.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutForwardRequestCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheme
    }
}

extension Adyen.Checkout.CheckoutForwardRequestCard: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cvc": cvc.map { _ in "hidden" } as Any,
                "encryptedCardNumber": encryptedCardNumber.map { _ in "hidden" } as Any,
                "encryptedExpiryMonth": encryptedExpiryMonth.map { _ in "hidden" } as Any,
                "encryptedExpiryYear": encryptedExpiryYear.map { _ in "hidden" } as Any,
                "encryptedSecurityCode": encryptedSecurityCode.map { _ in "hidden" } as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "holderName": holderName as Any,
                "number": number.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
