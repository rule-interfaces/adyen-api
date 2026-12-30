public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicOfferRepayment: Hashable, Sendable, JSON.Coded {
        public var term: Adyen.Webhooks.Capital.RepaymentTerm

        public init(term: Adyen.Webhooks.Capital.RepaymentTerm) {
            self.term = term
        }
    }
}
