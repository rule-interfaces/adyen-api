import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionLimits: Hashable, Sendable, JSON.Coded {
        @Named("maxAmount")
        public var maxAmount: Int64?
        @Named("minAmount")
        public var minAmount: Int64?

        public init(maxAmount: Int64? = nil, minAmount: Int64? = nil) {
            self.maxAmount = maxAmount
            self.minAmount = minAmount
        }
    }
}
