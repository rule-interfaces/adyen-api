import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUpdateNotificationData: Hashable, Sendable, JSON.Coded {
        public var capabilities: [String: Adyen.Webhooks.Management.AccountCapabilityData]
        @Named("merchantId")
        public var merchantId: String
        public var status: String
        @Named("legalEntityId")
        public var legalEntityId: String?

        public init(capabilities: [String: Adyen.Webhooks.Management.AccountCapabilityData], merchantId: String, status: String, legalEntityId: String? = nil) {
            self.capabilities = capabilities
            self.merchantId = merchantId
            self.status = status
            self.legalEntityId = legalEntityId
        }
    }
}
