import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProcessingState: Hashable, Sendable, JSON.Coded {
        @Named("disableReason")
        public var disableReason: String?
        public var disabled: Bool?
        @Named("processedFrom")
        public var processedFrom: Adyen.Webhooks.Platforms.Amount?
        @Named("processedTo")
        public var processedTo: Adyen.Webhooks.Platforms.Amount?
        @Named("tierNumber")
        public var tierNumber: Int32?

        public init(
            disableReason: String? = nil,
            disabled: Bool? = nil,
            processedFrom: Adyen.Webhooks.Platforms.Amount? = nil,
            processedTo: Adyen.Webhooks.Platforms.Amount? = nil,
            tierNumber: Int32? = nil
        ) {
            self.disableReason = disableReason
            self.disabled = disabled
            self.processedFrom = processedFrom
            self.processedTo = processedTo
            self.tierNumber = tierNumber
        }
    }
}
