import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Balance.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantBalance: Hashable, Sendable, JSON.Coded {
        @Named("availableFund")
        public var availableFund: Adyen.Balance.Control.Amount?
        public var deposit: Adyen.Balance.Control.Amount?
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("nextPayout")
        public var nextPayout: Adyen.Balance.Control.Amount?
        @Named("pendingBalance")
        public var pendingBalance: Adyen.Balance.Control.Amount?
        public var reserve: Adyen.Balance.Control.Amount?

        public init(
            availableFund: Adyen.Balance.Control.Amount? = nil,
            deposit: Adyen.Balance.Control.Amount? = nil,
            merchantAccount: String? = nil,
            nextPayout: Adyen.Balance.Control.Amount? = nil,
            pendingBalance: Adyen.Balance.Control.Amount? = nil,
            reserve: Adyen.Balance.Control.Amount? = nil
        ) {
            self.availableFund = availableFund
            self.deposit = deposit
            self.merchantAccount = merchantAccount
            self.nextPayout = nextPayout
            self.pendingBalance = pendingBalance
            self.reserve = reserve
        }
    }
}
