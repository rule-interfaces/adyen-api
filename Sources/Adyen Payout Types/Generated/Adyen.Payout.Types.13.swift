import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudResult: Hashable, Sendable, JSON.Coded {
        @Named("accountScore")
        public var accountScore: Int32
        public var results: [Adyen.Payout.FraudCheckResultWrapper]?

        public init(accountScore: Int32, results: [Adyen.Payout.FraudCheckResultWrapper]? = nil) {
            self.accountScore = accountScore
            self.results = results
        }
    }
}
