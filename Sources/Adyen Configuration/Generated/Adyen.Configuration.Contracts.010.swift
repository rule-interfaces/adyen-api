public import Adyen_Configuration_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.BalanceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecurringTopUps: RecurringTopUps.Interface, Sendable {
        public protocol Interface {
            func list(
                balanceAccountId: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RecurringTopUpsResult
            func create(
                balanceAccountId: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RecurringTopUp
            func update(
                balanceAccountId: String,
                topUpId: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RecurringTopUp
            func delete(balanceAccountId: String, topUpId: String) async throws(Adyen.Configuration.Failure) -> JSON
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "recurringTopUps"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "recurringTopUps"
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "recurringTopUps"
        \.topUpId
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "recurringTopUps"
        \.topUpId
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var cursor: String?

        public init(limit: Int32? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Configuration.TopUpCounterparty
        public var description: String
        @Named("topUpAmount")
        public var topUpAmount: Adyen.Configuration.TopUpAmount
        public var trigger: Adyen.Configuration.Trigger
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var status: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create.Status?

        public init(
            counterparty: Adyen.Configuration.TopUpCounterparty,
            description: String,
            topUpAmount: Adyen.Configuration.TopUpAmount,
            trigger: Adyen.Configuration.Trigger,
            referenceForBeneficiary: String? = nil,
            status: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create.Status? = nil
        ) {
            self.counterparty = counterparty
            self.description = description
            self.topUpAmount = topUpAmount
            self.trigger = trigger
            self.referenceForBeneficiary = referenceForBeneficiary
            self.status = status
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var status: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update.Status?
        @Named("topUpAmount")
        public var topUpAmount: Adyen.Configuration.TopUpAmountUpdate?
        public var trigger: Adyen.Configuration.TriggerUpdate?

        public init(
            description: String? = nil,
            referenceForBeneficiary: String? = nil,
            status: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update.Status? = nil,
            topUpAmount: Adyen.Configuration.TopUpAmountUpdate? = nil,
            trigger: Adyen.Configuration.TriggerUpdate? = nil
        ) {
            self.description = description
            self.referenceForBeneficiary = referenceForBeneficiary
            self.status = status
            self.topUpAmount = topUpAmount
            self.trigger = trigger
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create.Status {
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

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update.Status {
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

extension AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
