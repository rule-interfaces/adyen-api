public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicOfferRepayment: Hashable, Sendable, JSON.Coded {
        public var term: Adyen.Capital.RepaymentTerm

        public init(term: Adyen.Capital.RepaymentTerm) {
            self.term = term
        }
    }
}
