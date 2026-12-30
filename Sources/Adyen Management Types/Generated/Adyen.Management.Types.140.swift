import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalCommission: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("fixedAmount")
        public var fixedAmount: Int64?
        @Named("variablePercentage")
        public var variablePercentage: Int64?

        public init(balanceAccountId: String? = nil, fixedAmount: Int64? = nil, variablePercentage: Int64? = nil) {
            self.balanceAccountId = balanceAccountId
            self.fixedAmount = fixedAmount
            self.variablePercentage = variablePercentage
        }
    }
}
