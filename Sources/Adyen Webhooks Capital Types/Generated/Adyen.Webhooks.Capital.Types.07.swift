import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repayment: Hashable, Sendable, JSON.Coded {
        @Named("basisPoints")
        public var basisPoints: Int32
        public var term: Adyen.Webhooks.Capital.RepaymentTerm?
        public var threshold: Adyen.Webhooks.Capital.ThresholdRepayment?

        public init(basisPoints: Int32, term: Adyen.Webhooks.Capital.RepaymentTerm? = nil, threshold: Adyen.Webhooks.Capital.ThresholdRepayment? = nil) {
            self.basisPoints = basisPoints
            self.term = term
            self.threshold = threshold
        }
    }
}
