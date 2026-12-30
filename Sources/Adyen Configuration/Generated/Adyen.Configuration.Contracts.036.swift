public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransactionRules: TransactionRules.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenConfigurationContracts.API.TransactionRules.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRule
            func get(transactionRuleId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRuleResponse
            func update(
                transactionRuleId: String,
                _ request: AdyenConfigurationContracts.API.TransactionRules.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRule
            func delete(transactionRuleId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRule
        }
    }
}

extension AdyenConfigurationContracts.API.TransactionRules: HTTP.Interface {}

extension AdyenConfigurationContracts.API.TransactionRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/transactionRules"
        HTTP.Body.json(AdyenConfigurationContracts.API.TransactionRules.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/transactionRules"
        \.transactionRuleId
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/transactionRules"
        \.transactionRuleId
        HTTP.Body.json(AdyenConfigurationContracts.API.TransactionRules.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/transactionRules"
        \.transactionRuleId
    }
}

extension AdyenConfigurationContracts.API.TransactionRules {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.TransactionRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("entityKey")
        public var entityKey: Adyen.Configuration.TransactionRuleEntityKey
        public var interval: Adyen.Configuration.TransactionRuleInterval
        public var reference: String
        @Named("ruleRestrictions")
        public var ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions
        public var type: AdyenConfigurationContracts.API.TransactionRules.Request.Create.TypeValue
        @Named("aggregationLevel")
        public var aggregationLevel: String?
        @Named("endDate")
        public var endDate: String?
        @Named("outcomeType")
        public var outcomeType: AdyenConfigurationContracts.API.TransactionRules.Request.Create.OutcomeType?
        @Named("overridesRule")
        public var overridesRule: String?
        public var purpose: AdyenConfigurationContracts.API.TransactionRules.Request.Create.Purpose?
        @Named("requestType")
        public var requestType: AdyenConfigurationContracts.API.TransactionRules.Request.Create.RequestType?
        public var score: Int32?
        @Named("startDate")
        public var startDate: String?
        public var status: AdyenConfigurationContracts.API.TransactionRules.Request.Create.Status?

        @inline(never)
        public init(
            description: String,
            entityKey: Adyen.Configuration.TransactionRuleEntityKey,
            interval: Adyen.Configuration.TransactionRuleInterval,
            reference: String,
            ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions,
            type: AdyenConfigurationContracts.API.TransactionRules.Request.Create.TypeValue,
            aggregationLevel: String? = nil,
            endDate: String? = nil,
            outcomeType: AdyenConfigurationContracts.API.TransactionRules.Request.Create.OutcomeType? = nil,
            overridesRule: String? = nil,
            purpose: AdyenConfigurationContracts.API.TransactionRules.Request.Create.Purpose? = nil,
            requestType: AdyenConfigurationContracts.API.TransactionRules.Request.Create.RequestType? = nil,
            score: Int32? = nil,
            startDate: String? = nil,
            status: AdyenConfigurationContracts.API.TransactionRules.Request.Create.Status? = nil
        ) {
            self.description = description
            self.entityKey = entityKey
            self.interval = interval
            self.reference = reference
            self.ruleRestrictions = ruleRestrictions
            self.type = type
            self.aggregationLevel = aggregationLevel
            self.endDate = endDate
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

extension AdyenConfigurationContracts.API.TransactionRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("entityKey")
        public var entityKey: Adyen.Configuration.TransactionRuleEntityKey
        public var interval: Adyen.Configuration.TransactionRuleInterval
        public var reference: String
        @Named("ruleRestrictions")
        public var ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions
        public var type: AdyenConfigurationContracts.API.TransactionRules.Request.Update.TypeValue
        @Named("aggregationLevel")
        public var aggregationLevel: String?
        @Named("endDate")
        public var endDate: String?
        @Named("outcomeType")
        public var outcomeType: AdyenConfigurationContracts.API.TransactionRules.Request.Update.OutcomeType?
        @Named("overridesRule")
        public var overridesRule: String?
        public var purpose: AdyenConfigurationContracts.API.TransactionRules.Request.Update.Purpose?
        @Named("requestType")
        public var requestType: AdyenConfigurationContracts.API.TransactionRules.Request.Update.RequestType?
        public var score: Int32?
        @Named("startDate")
        public var startDate: String?
        public var status: AdyenConfigurationContracts.API.TransactionRules.Request.Update.Status?

        @inline(never)
        public init(
            description: String,
            entityKey: Adyen.Configuration.TransactionRuleEntityKey,
            interval: Adyen.Configuration.TransactionRuleInterval,
            reference: String,
            ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions,
            type: AdyenConfigurationContracts.API.TransactionRules.Request.Update.TypeValue,
            aggregationLevel: String? = nil,
            endDate: String? = nil,
            outcomeType: AdyenConfigurationContracts.API.TransactionRules.Request.Update.OutcomeType? = nil,
            overridesRule: String? = nil,
            purpose: AdyenConfigurationContracts.API.TransactionRules.Request.Update.Purpose? = nil,
            requestType: AdyenConfigurationContracts.API.TransactionRules.Request.Update.RequestType? = nil,
            score: Int32? = nil,
            startDate: String? = nil,
            status: AdyenConfigurationContracts.API.TransactionRules.Request.Update.Status? = nil
        ) {
            self.description = description
            self.entityKey = entityKey
            self.interval = interval
            self.reference = reference
            self.ruleRestrictions = ruleRestrictions
            self.type = type
            self.aggregationLevel = aggregationLevel
            self.endDate = endDate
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create.OutcomeType {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create.Purpose {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create.RequestType {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create.Status {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create.TypeValue {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create {
    public enum OutcomeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforceSca
        case hardBlock
        case scoreBased
        case timedBlock
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliance
        case fraud
        case internalPolicy
        case policy
        case system
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentication
        case authorization
        case bankTransfer
        case tokenization
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Create {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update.OutcomeType {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update.Purpose {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update.RequestType {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update.Status {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update.TypeValue {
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

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update {
    public enum OutcomeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforceSca
        case hardBlock
        case scoreBased
        case timedBlock
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliance
        case fraud
        case internalPolicy
        case policy
        case system
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentication
        case authorization
        case bankTransfer
        case tokenization
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.TransactionRules.Request.Update {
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
