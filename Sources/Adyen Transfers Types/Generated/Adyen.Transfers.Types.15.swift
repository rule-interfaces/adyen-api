import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashOutInfoCounterparty: Hashable, Sendable, JSON.Coded {
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(transferInstrumentId: String? = nil) {
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
