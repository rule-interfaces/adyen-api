import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitDcc: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderPercentage")
        public var accountHolderPercentage: Int64?

        public init(accountHolderPercentage: Int64? = nil) {
            self.accountHolderPercentage = accountHolderPercentage
        }
    }
}
