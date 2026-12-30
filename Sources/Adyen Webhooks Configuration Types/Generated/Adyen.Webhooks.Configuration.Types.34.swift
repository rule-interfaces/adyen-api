import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTopUpConfiguration: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Webhooks.Configuration.WebhookTopUpCounterparty
        public var description: String
        public var id: String
        public var status: Adyen.Webhooks.Configuration.WebhookTopUpConfiguration.Status
        @Named("topUpAmount")
        public var topUpAmount: Adyen.Webhooks.Configuration.WebhookTopUpAmount
        public var trigger: Adyen.Webhooks.Configuration.WebhookTopUpTrigger
        public var mandate: Adyen.Webhooks.Configuration.WebhookTopUpMandate?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?

        public init(
            counterparty: Adyen.Webhooks.Configuration.WebhookTopUpCounterparty,
            description: String,
            id: String,
            status: Adyen.Webhooks.Configuration.WebhookTopUpConfiguration.Status,
            topUpAmount: Adyen.Webhooks.Configuration.WebhookTopUpAmount,
            trigger: Adyen.Webhooks.Configuration.WebhookTopUpTrigger,
            mandate: Adyen.Webhooks.Configuration.WebhookTopUpMandate? = nil,
            referenceForBeneficiary: String? = nil
        ) {
            self.counterparty = counterparty
            self.description = description
            self.id = id
            self.status = status
            self.topUpAmount = topUpAmount
            self.trigger = trigger
            self.mandate = mandate
            self.referenceForBeneficiary = referenceForBeneficiary
        }
    }
}

extension Adyen.Webhooks.Configuration.WebhookTopUpConfiguration.Status {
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

extension Adyen.Webhooks.Configuration.WebhookTopUpConfiguration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
