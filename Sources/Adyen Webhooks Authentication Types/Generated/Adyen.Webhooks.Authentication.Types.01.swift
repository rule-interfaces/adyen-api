public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Authentication.AuthenticationNotificationData
        public var environment: String
        public let type: Adyen.Webhooks.Authentication.AuthenticationNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(data: Adyen.Webhooks.Authentication.AuthenticationNotificationData, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformAuthenticationCreated
        }

        private init(
            data: Adyen.Webhooks.Authentication.AuthenticationNotificationData,
            environment: String,
            type: Adyen.Webhooks.Authentication.AuthenticationNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Authentication.AuthenticationNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformAuthenticationCreated = "balancePlatform.authentication.created"
    }
}
