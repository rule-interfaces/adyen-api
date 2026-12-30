import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRule: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("entityKey")
        public var entityKey: Adyen.Configuration.TransactionRuleEntityKey
        public var interval: Adyen.Configuration.TransactionRuleInterval
        public var reference: String
        @Named("ruleRestrictions")
        public var ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions
        public var type: Adyen.Configuration.TransactionRule.TypeValue
        @Named("aggregationLevel")
        public var aggregationLevel: String?
        @Named("endDate")
        public var endDate: String?
        public var id: String?
        @Named("outcomeType")
        public var outcomeType: Adyen.Configuration.TransactionRule.OutcomeType?
        @Named("overridesRule")
        public var overridesRule: String?
        public var purpose: Adyen.Configuration.TransactionRule.Purpose?
        @Named("requestType")
        public var requestType: Adyen.Configuration.TransactionRule.RequestType?
        public var score: Int32?
        @Named("startDate")
        public var startDate: String?
        public var status: Adyen.Configuration.TransactionRule.Status?

        @inline(never)
        public init(
            description: String,
            entityKey: Adyen.Configuration.TransactionRuleEntityKey,
            interval: Adyen.Configuration.TransactionRuleInterval,
            reference: String,
            ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions,
            type: Adyen.Configuration.TransactionRule.TypeValue,
            aggregationLevel: String? = nil,
            endDate: String? = nil,
            id: String? = nil,
            outcomeType: Adyen.Configuration.TransactionRule.OutcomeType? = nil,
            overridesRule: String? = nil,
            purpose: Adyen.Configuration.TransactionRule.Purpose? = nil,
            requestType: Adyen.Configuration.TransactionRule.RequestType? = nil,
            score: Int32? = nil,
            startDate: String? = nil,
            status: Adyen.Configuration.TransactionRule.Status? = nil
        ) {
            self.description = description
            self.entityKey = entityKey
            self.interval = interval
            self.reference = reference
            self.ruleRestrictions = ruleRestrictions
            self.type = type
            self.aggregationLevel = aggregationLevel
            self.endDate = endDate
            self.id = id
            self.outcomeType = outcomeType
            self.overridesRule = overridesRule
            self.purpose = purpose
            self.requestType = requestType
            self.score = score
            self.startDate = startDate
            self.status = status
        }
    }
}

extension Adyen.Configuration.TransactionRule.OutcomeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforceSCA": .enforceSca
            case "hardBlock": .hardBlock
            case "scoreBased": .scoreBased
            case "timedBlock": .timedBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforceSca: "enforceSCA"
        case .hardBlock: "hardBlock"
        case .scoreBased: "scoreBased"
        case .timedBlock: "timedBlock"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransactionRule.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliance": .compliance
            case "fraud": .fraud
            case "internalPolicy": .internalPolicy
            case "policy": .policy
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliance: "compliance"
        case .fraud: "fraud"
        case .internalPolicy: "internalPolicy"
        case .policy: "policy"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransactionRule.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentication": .authentication
            case "authorization": .authorization
            case "bankTransfer": .bankTransfer
            case "tokenization": .tokenization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentication: "authentication"
        case .authorization: "authorization"
        case .bankTransfer: "bankTransfer"
        case .tokenization: "tokenization"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransactionRule.Status {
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

extension Adyen.Configuration.TransactionRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allowList": .allowList
            case "blockList": .blockList
            case "bypass": .bypass
            case "limitUsage": .limitUsage
            case "maxUsage": .maxUsage
            case "velocity": .velocity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowList: "allowList"
        case .blockList: "blockList"
        case .bypass: "bypass"
        case .limitUsage: "limitUsage"
        case .maxUsage: "maxUsage"
        case .velocity: "velocity"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransactionRule {
    public enum OutcomeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforceSca
        case hardBlock
        case scoreBased
        case timedBlock
        case other(String)
    }
}

extension Adyen.Configuration.TransactionRule {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliance
        case fraud
        case internalPolicy
        case policy
        case system
        case other(String)
    }
}

extension Adyen.Configuration.TransactionRule {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentication
        case authorization
        case bankTransfer
        case tokenization
        case other(String)
    }
}

extension Adyen.Configuration.TransactionRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Adyen.Configuration.TransactionRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowList
        case blockList
        case bypass
        case limitUsage
        case maxUsage
        case velocity
        case other(String)
    }
}
