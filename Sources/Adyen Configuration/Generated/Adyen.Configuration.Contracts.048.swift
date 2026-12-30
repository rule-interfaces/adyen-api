public import Adyen_Configuration_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScaAssociations: ScaAssociations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ListAssociationsResponse
            func update(
                _ headers: AdyenConfigurationContracts.API.ScaAssociations.Request.UpdateHeaders,
                _ request: AdyenConfigurationContracts.API.ScaAssociations.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ApproveAssociationResponse
            func delete(
                _ headers: AdyenConfigurationContracts.API.ScaAssociations.Request.DeleteHeaders,
                _ request: AdyenConfigurationContracts.API.ScaAssociations.Request.Delete
            ) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations: HTTP.Interface {}

extension AdyenConfigurationContracts.API.ScaAssociations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/scaAssociations"
        HTTP.Query.form(AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/scaAssociations"
        HTTP.Header.record(AdyenConfigurationContracts.API.ScaAssociations.Request.UpdateHeaders.self)
        HTTP.Body.json(AdyenConfigurationContracts.API.ScaAssociations.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/scaAssociations"
        HTTP.Header.record(AdyenConfigurationContracts.API.ScaAssociations.Request.DeleteHeaders.self)
        HTTP.Body.json(AdyenConfigurationContracts.API.ScaAssociations.Request.Delete.self)
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("entityType")
        public var entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery.EntityType
        @Named("entityId")
        public var entityId: String
        @Named("pageSize")
        public var pageSize: Int32
        @Named("pageNumber")
        public var pageNumber: Int32

        public init(entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery.EntityType, entityId: String, pageSize: Int32, pageNumber: Int32) {
            self.entityType = entityType
            self.entityId = entityId
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var wwwAuthenticate: String

        public init(wwwAuthenticate: String) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String
        @Named("entityType")
        public var entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.Update.EntityType
        @Named("scaDeviceIds")
        public var scaDeviceIds: [String]
        public var status: AdyenConfigurationContracts.API.ScaAssociations.Request.Update.Status

        public init(
            entityId: String,
            entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.Update.EntityType,
            scaDeviceIds: [String],
            status: AdyenConfigurationContracts.API.ScaAssociations.Request.Update.Status
        ) {
            self.entityId = entityId
            self.entityType = entityType
            self.scaDeviceIds = scaDeviceIds
            self.status = status
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var wwwAuthenticate: String

        public init(wwwAuthenticate: String) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String
        @Named("entityType")
        public var entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.Delete.EntityType
        @Named("scaDeviceIds")
        public var scaDeviceIds: [String]

        public init(entityId: String, entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.Delete.EntityType, scaDeviceIds: [String]) {
            self.entityId = entityId
            self.entityType = entityType
            self.scaDeviceIds = scaDeviceIds
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery.EntityType {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountHolder
        case legalEntity
        case paymentInstrument
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.UpdateHeaders {
    public static var names: [String] { ["WWW-Authenticate"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(wwwAuthenticate: values.wwwAuthenticate)
    }

    public var values: Values { .init(wwwAuthenticate: wwwAuthenticate) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("WWW-Authenticate")
        public var wwwAuthenticate: String

        public init(wwwAuthenticate: String) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.Update.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHolder": .accountHolder
            case "legalEntity": .legalEntity
            case "paymentInstrument": .paymentInstrument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHolder: "accountHolder"
        case .legalEntity: "legalEntity"
        case .paymentInstrument: "paymentInstrument"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pendingApproval": .pendingApproval
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingApproval: "pendingApproval"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.Update {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolder
        case legalEntity
        case paymentInstrument
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingApproval
        case active
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.DeleteHeaders {
    public static var names: [String] { ["WWW-Authenticate"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(wwwAuthenticate: values.wwwAuthenticate)
    }

    public var values: Values { .init(wwwAuthenticate: wwwAuthenticate) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("WWW-Authenticate")
        public var wwwAuthenticate: String

        public init(wwwAuthenticate: String) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.Delete.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHolder": .accountHolder
            case "legalEntity": .legalEntity
            case "paymentInstrument": .paymentInstrument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHolder: "accountHolder"
        case .legalEntity: "legalEntity"
        case .paymentInstrument: "paymentInstrument"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.ScaAssociations.Request.Delete {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolder
        case legalEntity
        case paymentInstrument
        case other(String)
    }
}
