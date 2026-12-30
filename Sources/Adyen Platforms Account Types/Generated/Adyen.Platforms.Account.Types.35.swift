import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProcessingState: Hashable, Sendable, JSON.Coded {
        @Named("disableReason")
        public var disableReason: String?
        public var disabled: Bool?
        @Named("processedFrom")
        public var processedFrom: Adyen.Platforms.Account.Amount?
        @Named("processedTo")
        public var processedTo: Adyen.Platforms.Account.Amount?
        @Named("tierNumber")
        public var tierNumber: Int32?

        public init(
            disableReason: String? = nil,
            disabled: Bool? = nil,
            processedFrom: Adyen.Platforms.Account.Amount? = nil,
            processedTo: Adyen.Platforms.Account.Amount? = nil,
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
