import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepConfigurationV2: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Webhooks.Configuration.SweepCounterparty
        public var currency: String
        public var id: String
        public var schedule: Adyen.Webhooks.Configuration.SweepSchedule
        public var category: Adyen.Webhooks.Configuration.SweepConfigurationV2.Category?
        public var description: String?
        public var priorities: [Adyen.Webhooks.Configuration.SweepConfigurationV2.Priorities]?
        public var reason: Adyen.Webhooks.Configuration.SweepConfigurationV2.Reason?
        @Named("reasonDetail")
        public var reasonDetail: String?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var status: Adyen.Webhooks.Configuration.SweepConfigurationV2.Status?
        @Named("sweepAmount")
        public var sweepAmount: Adyen.Webhooks.Configuration.Amount?
        @Named("targetAmount")
        public var targetAmount: Adyen.Webhooks.Configuration.Amount?
        @Named("triggerAmount")
        public var triggerAmount: Adyen.Webhooks.Configuration.Amount?
        public var type: Adyen.Webhooks.Configuration.SweepConfigurationV2.TypeValue?

        public init(
            counterparty: Adyen.Webhooks.Configuration.SweepCounterparty,
            currency: String,
            id: String,
            schedule: Adyen.Webhooks.Configuration.SweepSchedule,
            category: Adyen.Webhooks.Configuration.SweepConfigurationV2.Category? = nil,
            description: String? = nil,
            priorities: [Adyen.Webhooks.Configuration.SweepConfigurationV2.Priorities]? = nil,
            reason: Adyen.Webhooks.Configuration.SweepConfigurationV2.Reason? = nil,
            reasonDetail: String? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            status: Adyen.Webhooks.Configuration.SweepConfigurationV2.Status? = nil,
            sweepAmount: Adyen.Webhooks.Configuration.Amount? = nil,
            targetAmount: Adyen.Webhooks.Configuration.Amount? = nil,
            triggerAmount: Adyen.Webhooks.Configuration.Amount? = nil,
            type: Adyen.Webhooks.Configuration.SweepConfigurationV2.TypeValue? = nil
        ) {
            self.counterparty = counterparty
            self.currency = currency
            self.id = id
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2.Category {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2.Priorities {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2.Reason {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2.Status {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2.TypeValue {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2 {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case `internal`
        case platformPayment
        case other(String)
    }
}

extension Adyen.Webhooks.Configuration.SweepConfigurationV2 {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2 {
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

extension Adyen.Webhooks.Configuration.SweepConfigurationV2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Adyen.Webhooks.Configuration.SweepConfigurationV2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case other(String)
    }
}
