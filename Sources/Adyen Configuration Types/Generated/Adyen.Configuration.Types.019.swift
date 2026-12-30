import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpCounterparty: Hashable, Sendable, JSON.Coded {
        @Named("transferInstrumentId")
        public var transferInstrumentId: String

        public init(transferInstrumentId: String) {
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
