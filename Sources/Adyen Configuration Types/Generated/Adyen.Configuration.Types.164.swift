import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutSweepExecutionDetails: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("reasonCode")
        public var reasonCode: String?
        @Named("sweepConfigurationDisabled")
        public var sweepConfigurationDisabled: Bool?
        @Named("transferId")
        public var transferId: String?

        public init(reason: String? = nil, reasonCode: String? = nil, sweepConfigurationDisabled: Bool? = nil, transferId: String? = nil) {
            self.reason = reason
            self.reasonCode = reasonCode
            self.sweepConfigurationDisabled = sweepConfigurationDisabled
            self.transferId = transferId
        }
    }
}
