import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantInfoCounterparty: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(balanceAccountId: String? = nil, transferInstrumentId: String? = nil) {
            self.balanceAccountId = balanceAccountId
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
