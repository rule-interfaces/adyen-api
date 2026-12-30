public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantUpdatedNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Adyen.Webhooks.Management.AccountUpdateNotificationData
        public var environment: String
        public let type: Adyen.Webhooks.Management.MerchantUpdatedNotificationRequest.TypeValue

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: Adyen.Webhooks.Management.AccountUpdateNotificationData, environment: String) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.type = .merchantUpdated
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Adyen.Webhooks.Management.AccountUpdateNotificationData,
            environment: String,
            type: Adyen.Webhooks.Management.MerchantUpdatedNotificationRequest.TypeValue
        ) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Management.MerchantUpdatedNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Management.MerchantUpdatedNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case merchantUpdated = "merchant.updated"
    }
}
