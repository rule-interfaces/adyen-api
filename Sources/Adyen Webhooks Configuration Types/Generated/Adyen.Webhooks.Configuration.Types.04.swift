public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpConfigurationEventRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.TopUpWebhookData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.TopUpConfigurationEventRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.TopUpWebhookData,
            environment: String,
            type: Adyen.Webhooks.Configuration.TopUpConfigurationEventRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.TopUpConfigurationEventRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balanceAccount.recurringTopUp.created": .balancePlatformBalanceAccountRecurringTopUpCreated
            case "balancePlatform.balanceAccount.recurringTopUp.deleted": .balancePlatformBalanceAccountRecurringTopUpDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalanceAccountRecurringTopUpCreated: "balancePlatform.balanceAccount.recurringTopUp.created"
        case .balancePlatformBalanceAccountRecurringTopUpDeleted: "balancePlatform.balanceAccount.recurringTopUp.deleted"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.TopUpConfigurationEventRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalanceAccountRecurringTopUpCreated
        case balancePlatformBalanceAccountRecurringTopUpDeleted
        case other(String)
    }
}
