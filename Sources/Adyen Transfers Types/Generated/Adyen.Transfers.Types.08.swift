import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CounterpartyInfoV3: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("bankAccount")
        public var bankAccount: Adyen.Transfers.BankAccountV3?
        public var card: Adyen.Transfers.Card?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        @inline(never)
        public init(balanceAccountId: String? = nil, bankAccount: Adyen.Transfers.BankAccountV3? = nil, card: Adyen.Transfers.Card? = nil, transferInstrumentId: String? = nil) {
            self.balanceAccountId = balanceAccountId
            self.bankAccount = bankAccount
            self.card = card
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
