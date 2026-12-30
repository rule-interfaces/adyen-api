import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTopUpConfigurationUpdated: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Webhooks.Configuration.WebhookTopUpCounterparty
        public var description: String
        public var id: String
        public var status: Adyen.Webhooks.Configuration.WebhookTopUpConfigurationUpdated.Status
        @Named("topUpAmount")
        public var topUpAmount: Adyen.Webhooks.Configuration.WebhookTopUpAmount
        public var trigger: Adyen.Webhooks.Configuration.WebhookTopUpTrigger
        @Named("disabledReason")
        public var disabledReason: String?
        public var mandate: Adyen.Webhooks.Configuration.WebhookTopUpMandate?
        @Named("reasonDetail")
        public var reasonDetail: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?

        public init(
            counterparty: Adyen.Webhooks.Configuration.WebhookTopUpCounterparty,
            description: String,
            id: String,
            status: Adyen.Webhooks.Configuration.WebhookTopUpConfigurationUpdated.Status,
            topUpAmount: Adyen.Webhooks.Configuration.WebhookTopUpAmount,
            trigger: Adyen.Webhooks.Configuration.WebhookTopUpTrigger,
            disabledReason: String? = nil,
            mandate: Adyen.Webhooks.Configuration.WebhookTopUpMandate? = nil,
            reasonDetail: String? = nil,
            referenceForBeneficiary: String? = nil
        ) {
            self.counterparty = counterparty
            self.description = description
            self.id = id
            self.status = status
            self.topUpAmount = topUpAmount
            self.trigger = trigger
            self.disabledReason = disabledReason
            self.mandate = mandate
            self.reasonDetail = reasonDetail
            self.referenceForBeneficiary = referenceForBeneficiary
        }
    }
}

extension Adyen.Webhooks.Configuration.WebhookTopUpConfigurationUpdated.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.WebhookTopUpConfigurationUpdated {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
