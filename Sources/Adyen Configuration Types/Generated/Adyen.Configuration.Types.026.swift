import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferLimitListResponse: Hashable, Sendable, JSON.Coded {
        @Named("transferLimits")
        public var transferLimits: [Adyen.Configuration.TransferLimit]

        public init(transferLimits: [Adyen.Configuration.TransferLimit]) {
            self.transferLimits = transferLimits
        }
    }
}
