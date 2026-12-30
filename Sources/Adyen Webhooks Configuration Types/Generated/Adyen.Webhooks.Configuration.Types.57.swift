import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepCounterparty: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(balanceAccountId: String? = nil, merchantAccount: String? = nil, transferInstrumentId: String? = nil) {
            self.balanceAccountId = balanceAccountId
            self.merchantAccount = merchantAccount
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
