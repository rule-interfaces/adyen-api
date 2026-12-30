import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudCheckResultWrapper: Hashable, Sendable, JSON.Coded {
        @Named("FraudCheckResult")
        public var fraudCheckResult: Adyen.Payment.FraudCheckResult?

        public init(fraudCheckResult: Adyen.Payment.FraudCheckResult? = nil) {
            self.fraudCheckResult = fraudCheckResult
        }
    }
}
