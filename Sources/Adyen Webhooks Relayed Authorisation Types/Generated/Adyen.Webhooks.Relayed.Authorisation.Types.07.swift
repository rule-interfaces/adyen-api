import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceMutation: Hashable, Sendable, JSON.Coded {
        @Named("balanceAfter")
        public var balanceAfter: Adyen.Webhooks.Relayed.Authorisation.Amount?
        @Named("balanceBefore")
        public var balanceBefore: Adyen.Webhooks.Relayed.Authorisation.Amount?
        public var currency: String?
        @Named("mutationAmount")
        public var mutationAmount: Adyen.Webhooks.Relayed.Authorisation.Amount?
        public var type: String?

        public init(
            balanceAfter: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            balanceBefore: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            currency: String? = nil,
            mutationAmount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            type: String? = nil
        ) {
            self.balanceAfter = balanceAfter
            self.balanceBefore = balanceBefore
            self.currency = currency
            self.mutationAmount = mutationAmount
            self.type = type
        }
    }
}
