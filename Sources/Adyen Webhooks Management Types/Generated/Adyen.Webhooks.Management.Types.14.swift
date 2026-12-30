import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountCreateNotificationData: Hashable, Sendable, JSON.Coded {
        public var capabilities: [String: Adyen.Webhooks.Management.AccountCapabilityData]
        @Named("companyId")
        public var companyId: String
        @Named("merchantId")
        public var merchantId: String
        public var status: String
        @Named("legalEntityId")
        public var legalEntityId: String?

        public init(capabilities: [String: Adyen.Webhooks.Management.AccountCapabilityData], companyId: String, merchantId: String, status: String, legalEntityId: String? = nil) {
            self.capabilities = capabilities
            self.companyId = companyId
            self.merchantId = merchantId
            self.status = status
            self.legalEntityId = legalEntityId
        }
    }
}
