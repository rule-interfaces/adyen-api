import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repayment: Hashable, Sendable, JSON.Coded {
        @Named("basisPoints")
        public var basisPoints: Int32
        public var term: Adyen.Configuration.RepaymentTerm?
        public var threshold: Adyen.Configuration.ThresholdRepayment?

        public init(basisPoints: Int32, term: Adyen.Configuration.RepaymentTerm? = nil, threshold: Adyen.Configuration.ThresholdRepayment? = nil) {
            self.basisPoints = basisPoints
            self.term = term
            self.threshold = threshold
        }
    }
}
