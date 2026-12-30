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
    public struct PayoutSchedules: PayoutSchedules.Interface, Sendable {
        public protocol Interface {
            var executions: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions { get }
            func list(
                balanceAccountId: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfigurations
            func create(
                balanceAccountId: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfiguration
            func get(balanceAccountId: String, id: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfiguration
            func update(
                balanceAccountId: String,
                id: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccountConfiguration
            func delete(balanceAccountId: String, id: String) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "payoutSchedules"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "payoutSchedules"
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "payoutSchedules"
        \.id
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "payoutSchedules"
        \.id
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "payoutSchedules"
        \.id
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var currency: String?
        public var cursor: String?
        public var limit: Int32?

        public init(currency: String? = nil, cursor: String? = nil, limit: Int32? = nil) {
            self.currency = currency
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatformPayoutScheduleId")
        public var balancePlatformPayoutScheduleId: String
        @Named("transferInstrumentId")
        public var transferInstrumentId: String
        public var currency: String?
        public var description: String?
        public var enabled: Bool?
        public var frequency: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create.Frequency?
        @Named("frequencyValue")
        public var frequencyValue: Int32?
        @Named("maxPayoutAmount")
        public var maxPayoutAmount: Int64?
        @Named("minPayoutAmount")
        public var minPayoutAmount: Int64?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("retainedAmount")
        public var retainedAmount: Int64?
        @Named("salesDayClosingTime")
        public var salesDayClosingTime: String?

        public init(
            balancePlatformPayoutScheduleId: String,
            transferInstrumentId: String,
            currency: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            frequency: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create.Frequency? = nil,
            frequencyValue: Int32? = nil,
            maxPayoutAmount: Int64? = nil,
            minPayoutAmount: Int64? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            retainedAmount: Int64? = nil,
            salesDayClosingTime: String? = nil
        ) {
            self.balancePlatformPayoutScheduleId = balancePlatformPayoutScheduleId
            self.transferInstrumentId = transferInstrumentId
            self.currency = currency
            self.description = description
            self.enabled = enabled
            self.frequency = frequency
            self.frequencyValue = frequencyValue
            self.maxPayoutAmount = maxPayoutAmount
            self.minPayoutAmount = minPayoutAmount
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.retainedAmount = retainedAmount
            self.salesDayClosingTime = salesDayClosingTime
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var frequency: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update.Frequency?
        @Named("frequencyValue")
        public var frequencyValue: Int32?
        @Named("maxPayoutAmount")
        public var maxPayoutAmount: Int64?
        @Named("minPayoutAmount")
        public var minPayoutAmount: Int64?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("retainedAmount")
        public var retainedAmount: Int64?
        @Named("salesDayClosingTime")
        public var salesDayClosingTime: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            description: String? = nil,
            enabled: Bool? = nil,
            frequency: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update.Frequency? = nil,
            frequencyValue: Int32? = nil,
            maxPayoutAmount: Int64? = nil,
            minPayoutAmount: Int64? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            retainedAmount: Int64? = nil,
            salesDayClosingTime: String? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.frequency = frequency
            self.frequencyValue = frequencyValue
            self.maxPayoutAmount = maxPayoutAmount
            self.minPayoutAmount = minPayoutAmount
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.retainedAmount = retainedAmount
            self.salesDayClosingTime = salesDayClosingTime
            self.transferInstrumentId = transferInstrumentId
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "weekdays": .weekdays
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .weekdays: "weekdays"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Create {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case weekdays
        case monthly
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "weekdays": .weekdays
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .weekdays: "weekdays"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Request.Update {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case weekdays
        case monthly
        case other(String)
    }
}
