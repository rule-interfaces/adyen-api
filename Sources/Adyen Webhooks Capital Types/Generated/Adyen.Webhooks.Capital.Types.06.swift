import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantOfferFee: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Capital.Amount
        @Named("aprBasisPoints")
        public var aprBasisPoints: Int32?

        public init(amount: Adyen.Webhooks.Capital.Amount, aprBasisPoints: Int32? = nil) {
            self.amount = amount
            self.aprBasisPoints = aprBasisPoints
        }
    }
}
