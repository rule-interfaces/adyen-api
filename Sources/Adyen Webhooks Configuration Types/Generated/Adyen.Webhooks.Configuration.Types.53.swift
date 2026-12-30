import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTopUpCounterparty: Hashable, Sendable, JSON.Coded {
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(transferInstrumentId: String? = nil) {
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
