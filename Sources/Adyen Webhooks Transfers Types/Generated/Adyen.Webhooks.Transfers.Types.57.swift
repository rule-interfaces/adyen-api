import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardIdentification: Hashable, Sendable, JSON.Coded {
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("issueNumber")
        public var issueNumber: String?
        public var number: String?
        @Named("startMonth")
        public var startMonth: String?
        @Named("startYear")
        public var startYear: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            issueNumber: String? = nil,
            number: String? = nil,
            startMonth: String? = nil,
            startYear: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.issueNumber = issueNumber
            self.number = number
            self.startMonth = startMonth
            self.startYear = startYear
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Webhooks.Transfers.CardIdentification: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "issueNumber": issueNumber as Any,
                "number": number.map { _ in "hidden" } as Any,
                "startMonth": startMonth as Any,
                "startYear": startYear as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
            ],
            displayStyle: .struct
        )
    }
}
