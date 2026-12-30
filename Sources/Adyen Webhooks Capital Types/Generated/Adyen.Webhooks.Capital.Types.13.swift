public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThresholdRepayment: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Capital.Amount

        public init(amount: Adyen.Webhooks.Capital.Amount) {
            self.amount = amount
        }
    }
}
