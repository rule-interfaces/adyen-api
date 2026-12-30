import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repayment: Hashable, Sendable, JSON.Coded {
        @Named("basisPoints")
        public var basisPoints: Int32
        public var term: Adyen.Capital.RepaymentTerm?
        public var threshold: Adyen.Capital.ThresholdRepayment?

        public init(basisPoints: Int32, term: Adyen.Capital.RepaymentTerm? = nil, threshold: Adyen.Capital.ThresholdRepayment? = nil) {
            self.basisPoints = basisPoints
            self.term = term
            self.threshold = threshold
        }
    }
}
