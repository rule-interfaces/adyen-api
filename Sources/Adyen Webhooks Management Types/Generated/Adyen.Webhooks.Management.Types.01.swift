public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantCreatedNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Adyen.Webhooks.Management.AccountCreateNotificationData
        public var environment: String
        public let type: Adyen.Webhooks.Management.MerchantCreatedNotificationRequest.TypeValue

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: Adyen.Webhooks.Management.AccountCreateNotificationData, environment: String) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.type = .merchantCreated
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Adyen.Webhooks.Management.AccountCreateNotificationData,
            environment: String,
            type: Adyen.Webhooks.Management.MerchantCreatedNotificationRequest.TypeValue
        ) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Management.MerchantCreatedNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Management.MerchantCreatedNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case merchantCreated = "merchant.created"
    }
}
