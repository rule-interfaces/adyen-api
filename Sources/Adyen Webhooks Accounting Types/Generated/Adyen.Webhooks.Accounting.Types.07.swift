import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CounterpartyV3: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("bankAccount")
        public var bankAccount: Adyen.Webhooks.Accounting.BankAccountV3?
        public var merchant: Adyen.Webhooks.Accounting.MerchantData?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            balanceAccountId: String? = nil,
            bankAccount: Adyen.Webhooks.Accounting.BankAccountV3? = nil,
            merchant: Adyen.Webhooks.Accounting.MerchantData? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.bankAccount = bankAccount
            self.merchant = merchant
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
