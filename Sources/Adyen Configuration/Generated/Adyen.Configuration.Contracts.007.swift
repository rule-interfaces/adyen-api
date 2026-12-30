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
    public struct Sweeps: Sweeps.Interface, Sendable {
        public protocol Interface {
            var executions: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions { get }
            func list(
                balanceAccountId: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceSweepConfigurationsResponse
            func create(
                balanceAccountId: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SweepConfigurationV2
            func get(balanceAccountId: String, sweepId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SweepConfigurationV2
            func update(
                balanceAccountId: String,
                sweepId: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SweepConfigurationV2
            func delete(balanceAccountId: String, sweepId: String) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "sweeps"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "sweeps"
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "sweeps"
        \.sweepId
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "sweeps"
        \.sweepId
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "sweeps"
        \.sweepId
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32?
        public var limit: Int32?

        public init(offset: Int32? = nil, limit: Int32? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Configuration.SweepCounterparty
        public var currency: String
        public var schedule: Adyen.Configuration.SweepSchedule
        public var category: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Category?
        public var description: String?
        public var priorities: [AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Priorities]?
        public var reason: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Reason?
        @Named("reasonDetail")
        public var reasonDetail: String?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var status: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Status?
        @Named("sweepAmount")
        public var sweepAmount: Adyen.Configuration.Amount?
        @Named("targetAmount")
        public var targetAmount: Adyen.Configuration.Amount?
        @Named("triggerAmount")
        public var triggerAmount: Adyen.Configuration.Amount?
        public var type: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.TypeValue?

        public init(
            counterparty: Adyen.Configuration.SweepCounterparty,
            currency: String,
            schedule: Adyen.Configuration.SweepSchedule,
            category: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Category? = nil,
            description: String? = nil,
            priorities: [AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Priorities]? = nil,
            reason: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Reason? = nil,
            reasonDetail: String? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            status: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Status? = nil,
            sweepAmount: Adyen.Configuration.Amount? = nil,
            targetAmount: Adyen.Configuration.Amount? = nil,
            triggerAmount: Adyen.Configuration.Amount? = nil,
            type: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.TypeValue? = nil
        ) {
            self.counterparty = counterparty
            self.currency = currency
            self.schedule = schedule
            self.category = category
            self.description = description
            self.priorities = priorities
            self.reason = reason
            self.reasonDetail = reasonDetail
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.status = status
            self.sweepAmount = sweepAmount
            self.targetAmount = targetAmount
            self.triggerAmount = triggerAmount
            self.type = type
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var category: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Category?
        public var counterparty: Adyen.Configuration.SweepCounterparty?
        public var currency: String?
        public var description: String?
        public var id: String?
        public var priorities: [AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Priorities]?
        public var reason: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Reason?
        @Named("reasonDetail")
        public var reasonDetail: String?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var schedule: Adyen.Configuration.SweepSchedule?
        public var status: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Status?
        @Named("sweepAmount")
        public var sweepAmount: Adyen.Configuration.Amount?
        @Named("targetAmount")
        public var targetAmount: Adyen.Configuration.Amount?
        @Named("triggerAmount")
        public var triggerAmount: Adyen.Configuration.Amount?
        public var type: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.TypeValue?

        public init(
            category: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Category? = nil,
            counterparty: Adyen.Configuration.SweepCounterparty? = nil,
            currency: String? = nil,
            description: String? = nil,
            id: String? = nil,
            priorities: [AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Priorities]? = nil,
            reason: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Reason? = nil,
            reasonDetail: String? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            schedule: Adyen.Configuration.SweepSchedule? = nil,
            status: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Status? = nil,
            sweepAmount: Adyen.Configuration.Amount? = nil,
            targetAmount: Adyen.Configuration.Amount? = nil,
            triggerAmount: Adyen.Configuration.Amount? = nil,
            type: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.TypeValue? = nil
        ) {
            self.category = category
            self.counterparty = counterparty
            self.currency = currency
            self.description = description
            self.id = id
            self.priorities = priorities
            self.reason = reason
            self.reasonDetail = reasonDetail
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.schedule = schedule
            self.status = status
            self.sweepAmount = sweepAmount
            self.targetAmount = targetAmount
            self.triggerAmount = triggerAmount
            self.type = type
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "internal": .`internal`
            case "platformPayment": .platformPayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .`internal`: "internal"
        case .platformPayment: "platformPayment"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Priorities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHierarchyNotActive": .accountHierarchyNotActive
            case "amountLimitExceeded": .amountLimitExceeded
            case "approved": .approved
            case "counterpartyAccountBlocked": .counterpartyAccountBlocked
            case "counterpartyAccountClosed": .counterpartyAccountClosed
            case "counterpartyAccountNotFound": .counterpartyAccountNotFound
            case "counterpartyAddressRequired": .counterpartyAddressRequired
            case "counterpartyBankTimedOut": .counterpartyBankTimedOut
            case "counterpartyBankUnavailable": .counterpartyBankUnavailable
            case "directDebitNotSupported": .directDebitNotSupported
            case "error": .error
            case "notEnoughBalance": .notEnoughBalance
            case "refusedByCounterpartyBank": .refusedByCounterpartyBank
            case "routeNotFound": .routeNotFound
            case "transferInstrumentDoesNotExist": .transferInstrumentDoesNotExist
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHierarchyNotActive: "accountHierarchyNotActive"
        case .amountLimitExceeded: "amountLimitExceeded"
        case .approved: "approved"
        case .counterpartyAccountBlocked: "counterpartyAccountBlocked"
        case .counterpartyAccountClosed: "counterpartyAccountClosed"
        case .counterpartyAccountNotFound: "counterpartyAccountNotFound"
        case .counterpartyAddressRequired: "counterpartyAddressRequired"
        case .counterpartyBankTimedOut: "counterpartyBankTimedOut"
        case .counterpartyBankUnavailable: "counterpartyBankUnavailable"
        case .directDebitNotSupported: "directDebitNotSupported"
        case .error: "error"
        case .notEnoughBalance: "notEnoughBalance"
        case .refusedByCounterpartyBank: "refusedByCounterpartyBank"
        case .routeNotFound: "routeNotFound"
        case .transferInstrumentDoesNotExist: "transferInstrumentDoesNotExist"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.Status {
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

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pull: "pull"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case `internal`
        case platformPayment
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create {
    public enum Priorities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHierarchyNotActive
        case amountLimitExceeded
        case approved
        case counterpartyAccountBlocked
        case counterpartyAccountClosed
        case counterpartyAccountNotFound
        case counterpartyAddressRequired
        case counterpartyBankTimedOut
        case counterpartyBankUnavailable
        case directDebitNotSupported
        case error
        case notEnoughBalance
        case refusedByCounterpartyBank
        case routeNotFound
        case transferInstrumentDoesNotExist
        case unknown
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "internal": .`internal`
            case "platformPayment": .platformPayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .`internal`: "internal"
        case .platformPayment: "platformPayment"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Priorities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHierarchyNotActive": .accountHierarchyNotActive
            case "amountLimitExceeded": .amountLimitExceeded
            case "approved": .approved
            case "counterpartyAccountBlocked": .counterpartyAccountBlocked
            case "counterpartyAccountClosed": .counterpartyAccountClosed
            case "counterpartyAccountNotFound": .counterpartyAccountNotFound
            case "counterpartyAddressRequired": .counterpartyAddressRequired
            case "counterpartyBankTimedOut": .counterpartyBankTimedOut
            case "counterpartyBankUnavailable": .counterpartyBankUnavailable
            case "directDebitNotSupported": .directDebitNotSupported
            case "error": .error
            case "notEnoughBalance": .notEnoughBalance
            case "refusedByCounterpartyBank": .refusedByCounterpartyBank
            case "routeNotFound": .routeNotFound
            case "transferInstrumentDoesNotExist": .transferInstrumentDoesNotExist
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHierarchyNotActive: "accountHierarchyNotActive"
        case .amountLimitExceeded: "amountLimitExceeded"
        case .approved: "approved"
        case .counterpartyAccountBlocked: "counterpartyAccountBlocked"
        case .counterpartyAccountClosed: "counterpartyAccountClosed"
        case .counterpartyAccountNotFound: "counterpartyAccountNotFound"
        case .counterpartyAddressRequired: "counterpartyAddressRequired"
        case .counterpartyBankTimedOut: "counterpartyBankTimedOut"
        case .counterpartyBankUnavailable: "counterpartyBankUnavailable"
        case .directDebitNotSupported: "directDebitNotSupported"
        case .error: "error"
        case .notEnoughBalance: "notEnoughBalance"
        case .refusedByCounterpartyBank: "refusedByCounterpartyBank"
        case .routeNotFound: "routeNotFound"
        case .transferInstrumentDoesNotExist: "transferInstrumentDoesNotExist"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.Status {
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

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pull: "pull"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case `internal`
        case platformPayment
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update {
    public enum Priorities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHierarchyNotActive
        case amountLimitExceeded
        case approved
        case counterpartyAccountBlocked
        case counterpartyAccountClosed
        case counterpartyAccountNotFound
        case counterpartyAddressRequired
        case counterpartyBankTimedOut
        case counterpartyBankUnavailable
        case directDebitNotSupported
        case error
        case notEnoughBalance
        case refusedByCounterpartyBank
        case routeNotFound
        case transferInstrumentDoesNotExist
        case unknown
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case other(String)
    }
}
