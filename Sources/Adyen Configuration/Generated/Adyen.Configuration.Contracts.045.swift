public import Adyen_Configuration_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AdyenConfigurationContracts.API.BalancePlatforms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferLimits: TransferLimits.Interface, Sendable {
        public protocol Interface {
            func list(
                balancePlatformId: String,
                _ query: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimitListResponse
            func create(
                balancePlatformId: String,
                _ request: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimit
            func get(balancePlatformId: String, transferLimitId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimit
            func delete(balancePlatformId: String, transferLimitId: String) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "transferLimits"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "transferLimits"
        HTTP.Body.json(AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "transferLimits"
        \.transferLimitId
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "transferLimits"
        \.transferLimitId
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scope: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Scope?
        @Named("transferType")
        public var transferType: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.TransferType?
        public var status: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Status?

        public init(
            scope: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Scope? = nil,
            transferType: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.TransferType? = nil,
            status: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Status? = nil
        ) {
            self.scope = scope
            self.transferType = transferType
            self.status = status
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Configuration.Amount
        public var scope: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.Scope
        @Named("transferType")
        public var transferType: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.TransferType
        @Named("endsAt")
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reference: String?
        @Named("scaInformation")
        public var scaInformation: Adyen.Configuration.CreateScaInformation?
        @Named("startsAt")
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            amount: Adyen.Configuration.Amount,
            scope: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.Scope,
            transferType: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.TransferType,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reference: String? = nil,
            scaInformation: Adyen.Configuration.CreateScaInformation? = nil,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amount = amount
            self.scope = scope
            self.transferType = transferType
            self.endsAt = endsAt
            self.reference = reference
            self.scaInformation = scaInformation
            self.startsAt = startsAt
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.TransferType {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perDay
        case perTransaction
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery {
    public enum TransferType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case instant
        case all
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case pendingSca = "pendingSCA"
        case scheduled
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "perDay": .perDay
            case "perTransaction": .perTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perDay: "perDay"
        case .perTransaction: "perTransaction"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.TransferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "instant": .instant
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "instant"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perDay
        case perTransaction
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create {
    public enum TransferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case all
        case other(String)
    }
}
