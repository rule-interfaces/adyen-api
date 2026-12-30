import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermitRestriction: Hashable, Sendable, JSON.Coded {
        @Named("maxAmount")
        public var maxAmount: Adyen.Recurring.Amount?
        @Named("singleTransactionLimit")
        public var singleTransactionLimit: Adyen.Recurring.Amount?
        @Named("singleUse")
        public var singleUse: Bool?

        public init(maxAmount: Adyen.Recurring.Amount? = nil, singleTransactionLimit: Adyen.Recurring.Amount? = nil, singleUse: Bool? = nil) {
            self.maxAmount = maxAmount
            self.singleTransactionLimit = singleTransactionLimit
            self.singleUse = singleUse
        }
    }
}
