import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grant: Hashable, Sendable, JSON.Coded {
        public var balances: Adyen.Webhooks.Capital.Balance
        @Named("grantAccountId")
        public var grantAccountId: String
        @Named("grantOfferId")
        public var grantOfferId: String
        public var id: String
        public var status: Adyen.Webhooks.Capital.Status
        public var counterparty: Adyen.Webhooks.Capital.GrantCounterparty?

        public init(
            balances: Adyen.Webhooks.Capital.Balance,
            grantAccountId: String,
            grantOfferId: String,
            id: String,
            status: Adyen.Webhooks.Capital.Status,
            counterparty: Adyen.Webhooks.Capital.GrantCounterparty? = nil
        ) {
            self.balances = balances
            self.grantAccountId = grantAccountId
            self.grantOfferId = grantOfferId
            self.id = id
            self.status = status
            self.counterparty = counterparty
        }
    }
}
