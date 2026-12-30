public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThresholdRepayment: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Transfers.Amount

        public init(amount: Adyen.Transfers.Amount) {
            self.amount = amount
        }
    }
}
