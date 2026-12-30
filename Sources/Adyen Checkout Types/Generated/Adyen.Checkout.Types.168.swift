import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudResult: Hashable, Sendable, JSON.Coded {
        @Named("accountScore")
        public var accountScore: Int32
        public var results: [Adyen.Checkout.FraudCheckResult]?

        public init(accountScore: Int32, results: [Adyen.Checkout.FraudCheckResult]? = nil) {
            self.accountScore = accountScore
            self.results = results
        }
    }
}
