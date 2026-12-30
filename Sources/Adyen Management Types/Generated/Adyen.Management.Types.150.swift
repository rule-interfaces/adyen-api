import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreSplitConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("splitConfigurationId")
        public var splitConfigurationId: String?

        public init(balanceAccountId: String? = nil, splitConfigurationId: String? = nil) {
            self.balanceAccountId = balanceAccountId
            self.splitConfigurationId = splitConfigurationId
        }
    }
}
