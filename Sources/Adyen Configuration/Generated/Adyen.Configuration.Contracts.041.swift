public import Adyen_Configuration_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(balancePlatformId: String, webhookId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.WebhookSettings
            func create(
                balancePlatformId: String,
                webhookId: String,
                _ request: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceWebhookSetting
            func get(balancePlatformId: String, webhookId: String, settingId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceWebhookSetting
            func update(
                balancePlatformId: String,
                webhookId: String,
                settingId: String,
                _ request: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceWebhookSetting
            func delete(balancePlatformId: String, webhookId: String, settingId: String) async throws(Adyen.Configuration.Failure) -> JSON
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "webhooks"
        \.webhookId
        "settings"
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "webhooks"
        \.webhookId
        "settings"
        HTTP.Body.json(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "webhooks"
        \.webhookId
        "settings"
        \.settingId
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "webhooks"
        \.webhookId
        "settings"
        \.settingId
        HTTP.Body.json(AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "webhooks"
        \.webhookId
        "settings"
        \.settingId
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.Status
        public var target: Adyen.Configuration.Target
        public let type: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.TypeValue
        public var conditions: [Adyen.Configuration.Condition]?

        public init(
            currency: String,
            status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.Status,
            target: Adyen.Configuration.Target,
            conditions: [Adyen.Configuration.Condition]? = nil
        ) {
            self.currency = currency
            self.status = status
            self.target = target
            self.conditions = conditions
            self.type = .balance
        }

        private init(
            currency: String,
            status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.Status,
            target: Adyen.Configuration.Target,
            type: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.TypeValue,
            conditions: [Adyen.Configuration.Condition]?
        ) {
            self.currency = currency
            self.status = status
            self.target = target
            self.type = type
            self.conditions = conditions
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var conditions: [Adyen.Configuration.Condition]?
        public var currency: String?
        public var status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update.Status?
        public var target: Adyen.Configuration.TargetUpdate?
        public var type: String?

        public init(
            conditions: [Adyen.Configuration.Condition]? = nil,
            currency: String? = nil,
            status: AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update.Status? = nil,
            target: Adyen.Configuration.TargetUpdate? = nil,
            type: String? = nil
        ) {
            self.conditions = conditions
            self.currency = currency
            self.status = status
            self.target = target
            self.type = type
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.Status {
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

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balance
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update.Status {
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

extension AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
