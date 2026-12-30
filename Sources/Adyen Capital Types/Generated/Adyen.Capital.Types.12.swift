import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grant: Hashable, Sendable, JSON.Coded {
        public var balances: Adyen.Capital.Balance
        @Named("grantAccountId")
        public var grantAccountId: String
        @Named("grantOfferId")
        public var grantOfferId: String
        public var id: String
        public var status: Adyen.Capital.Status
        public var counterparty: Adyen.Capital.GrantCounterparty?

        public init(balances: Adyen.Capital.Balance, grantAccountId: String, grantOfferId: String, id: String, status: Adyen.Capital.Status, counterparty: Adyen.Capital.GrantCounterparty? = nil) {
            self.balances = balances
            self.grantAccountId = grantAccountId
            self.grantOfferId = grantOfferId
            self.id = id
            self.status = status
            self.counterparty = counterparty
        }
    }
}
