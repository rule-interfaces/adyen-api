import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repayment: Hashable, Sendable, JSON.Coded {
        @Named("basisPoints")
        public var basisPoints: Int32
        public var term: Adyen.Transfers.RepaymentTerm?
        public var threshold: Adyen.Transfers.ThresholdRepayment?

        public init(basisPoints: Int32, term: Adyen.Transfers.RepaymentTerm? = nil, threshold: Adyen.Transfers.ThresholdRepayment? = nil) {
            self.basisPoints = basisPoints
            self.term = term
            self.threshold = threshold
        }
    }
}
