import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationCounterParty: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("bankAccount")
        public var bankAccount: Adyen.Webhooks.Transfers.BankAccountV3?
        public var card: Adyen.Webhooks.Transfers.Card?
        public var merchant: Adyen.Webhooks.Transfers.TransferNotificationMerchantData?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        @inline(never)
        public init(
            balanceAccountId: String? = nil,
            bankAccount: Adyen.Webhooks.Transfers.BankAccountV3? = nil,
            card: Adyen.Webhooks.Transfers.Card? = nil,
            merchant: Adyen.Webhooks.Transfers.TransferNotificationMerchantData? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.bankAccount = bankAccount
            self.card = card
            self.merchant = merchant
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
