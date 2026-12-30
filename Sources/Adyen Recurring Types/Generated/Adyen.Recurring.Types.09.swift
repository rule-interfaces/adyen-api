import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var cvc: String?
        @Named("expiryMonth")
        public var expiryMonth: String?
        @Named("expiryYear")
        public var expiryYear: String?
        @Named("holderName")
        public var holderName: String?
        @Named("issueNumber")
        public var issueNumber: String?
        public var number: String?
        @Named("startMonth")
        public var startMonth: String?
        @Named("startYear")
        public var startYear: String?

        public init(
            cvc: String? = nil,
            expiryMonth: String? = nil,
            expiryYear: String? = nil,
            holderName: String? = nil,
            issueNumber: String? = nil,
            number: String? = nil,
            startMonth: String? = nil,
            startYear: String? = nil
        ) {
            self.cvc = cvc
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.holderName = holderName
            self.issueNumber = issueNumber
            self.number = number
            self.startMonth = startMonth
            self.startYear = startYear
        }
    }
}

extension Adyen.Recurring.Card: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cvc": cvc.map { _ in "hidden" } as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "holderName": holderName as Any,
                "issueNumber": issueNumber as Any,
                "number": number.map { _ in "hidden" } as Any,
                "startMonth": startMonth as Any,
                "startYear": startYear as Any,
            ],
            displayStyle: .struct
        )
    }
}
