import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantCounterparty: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String?
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(accountHolderId: String? = nil, balanceAccountId: String? = nil, transferInstrumentId: String? = nil) {
            self.accountHolderId = accountHolderId
            self.balanceAccountId = balanceAccountId
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
