import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodToStore: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var cvc: String?
        @Named("encryptedCard")
        public var encryptedCard: String?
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
        @Named("networkTxReference")
        public var networkTxReference: String?
        public var number: String?
        @Named("transactionLinkId")
        public var transactionLinkId: String?
        public var type: String?

        public init(
            brand: String? = nil,
            cvc: String? = nil,
            encryptedCard: String? = nil,
            encryptedCardNumber: String? = nil,
            encryptedExpiryMonth: String? = nil,
            encryptedExpiryYear: String? = nil,
            encryptedSecurityCode: String? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            holderName: String? = nil,
            networkTxReference: String? = nil,
            number: String? = nil,
            transactionLinkId: String? = nil,
            type: String? = nil
        ) {
            self.brand = brand
            self.cvc = cvc
            self.encryptedCard = encryptedCard
            self.encryptedCardNumber = encryptedCardNumber
            self.encryptedExpiryMonth = encryptedExpiryMonth
            self.encryptedExpiryYear = encryptedExpiryYear
            self.encryptedSecurityCode = encryptedSecurityCode
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.holderName = holderName
            self.networkTxReference = networkTxReference
            self.number = number
            self.transactionLinkId = transactionLinkId
            self.type = type
        }
    }
}

extension Adyen.Checkout.PaymentMethodToStore: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "brand": brand as Any,
                "cvc": cvc.map { _ in "hidden" } as Any,
                "encryptedCard": encryptedCard.map { _ in "hidden" } as Any,
                "encryptedCardNumber": encryptedCardNumber.map { _ in "hidden" } as Any,
                "encryptedExpiryMonth": encryptedExpiryMonth.map { _ in "hidden" } as Any,
                "encryptedExpiryYear": encryptedExpiryYear.map { _ in "hidden" } as Any,
                "encryptedSecurityCode": encryptedSecurityCode.map { _ in "hidden" } as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "holderName": holderName as Any,
                "networkTxReference": networkTxReference as Any,
                "number": number.map { _ in "hidden" } as Any,
                "transactionLinkId": transactionLinkId as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
