import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudCheckResultWrapper: Hashable, Sendable, JSON.Coded {
        @Named("FraudCheckResult")
        public var fraudCheckResult: Adyen.Payout.FraudCheckResult?

        public init(fraudCheckResult: Adyen.Payout.FraudCheckResult? = nil) {
            self.fraudCheckResult = fraudCheckResult
        }
    }
}
