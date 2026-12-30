import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counterparty: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("bankAccount")
        public var bankAccount: Adyen.Webhooks.Payments.BankAccountInfo?
        public var merchant: Adyen.Webhooks.Payments.MerchantData?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            balanceAccountId: String? = nil,
            bankAccount: Adyen.Webhooks.Payments.BankAccountInfo? = nil,
            merchant: Adyen.Webhooks.Payments.MerchantData? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.bankAccount = bankAccount
            self.merchant = merchant
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
