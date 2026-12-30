public import Adyen_Management_Types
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

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String, _ query: AdyenManagementContracts1.Companies.Webhooks.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListWebhooksResponse
            func create(companyId: String, _ request: AdyenManagementContracts1.Companies.Webhooks.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook
            func get(companyId: String, webhookId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook
            func update(companyId: String, webhookId: String, _ request: AdyenManagementContracts1.Companies.Webhooks.Request.Update) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook
            func delete(companyId: String, webhookId: String) async throws(Adyen.Management.Failure)
            func generateHmac(companyId: String, webhookId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateHmacKeyResponse
            func test(
                companyId: String,
                webhookId: String,
                _ request: AdyenManagementContracts1.Companies.Webhooks.Request.Test
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TestWebhookResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "webhooks"
        HTTP.Query.form(AdyenManagementContracts1.Companies.Webhooks.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "webhooks"
        HTTP.Body.json(AdyenManagementContracts1.Companies.Webhooks.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "webhooks"
        \.webhookId
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "webhooks"
        \.webhookId
        HTTP.Body.json(AdyenManagementContracts1.Companies.Webhooks.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/companies"
        \.companyId
        "webhooks"
        \.webhookId
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.GenerateHmac: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "webhooks"
        \.webhookId
        "generateHmac"
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "webhooks"
        \.webhookId
        "test"
        HTTP.Body.json(AdyenManagementContracts1.Companies.Webhooks.Request.Test.self)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("communicationFormat")
        public var communicationFormat: AdyenManagementContracts1.Companies.Webhooks.Request.Create.CommunicationFormat
        @Named("filterMerchantAccountType")
        public var filterMerchantAccountType: AdyenManagementContracts1.Companies.Webhooks.Request.Create.FilterMerchantAccountType
        @Named("filterMerchantAccounts")
        public var filterMerchantAccounts: [String]
        public var type: String
        public var url: String
        @Named("acceptsExpiredCertificate")
        public var acceptsExpiredCertificate: Bool?
        @Named("acceptsSelfSignedCertificate")
        public var acceptsSelfSignedCertificate: Bool?
        @Named("acceptsUntrustedRootCertificate")
        public var acceptsUntrustedRootCertificate: Bool?
        @Named("additionalSettings")
        public var additionalSettings: Adyen.Management.AdditionalSettings?
        public var description: String?
        @Named("encryptionProtocol")
        public var encryptionProtocol: AdyenManagementContracts1.Companies.Webhooks.Request.Create.EncryptionProtocol?
        @Named("networkType")
        public var networkType: AdyenManagementContracts1.Companies.Webhooks.Request.Create.NetworkType?
        public var password: String?
        @Named("populateSoapActionHeader")
        public var populateSoapActionHeader: Bool?
        public var username: String?

        public init(
            active: Bool,
            communicationFormat: AdyenManagementContracts1.Companies.Webhooks.Request.Create.CommunicationFormat,
            filterMerchantAccountType: AdyenManagementContracts1.Companies.Webhooks.Request.Create.FilterMerchantAccountType,
            filterMerchantAccounts: [String],
            type: String,
            url: String,
            acceptsExpiredCertificate: Bool? = nil,
            acceptsSelfSignedCertificate: Bool? = nil,
            acceptsUntrustedRootCertificate: Bool? = nil,
            additionalSettings: Adyen.Management.AdditionalSettings? = nil,
            description: String? = nil,
            encryptionProtocol: AdyenManagementContracts1.Companies.Webhooks.Request.Create.EncryptionProtocol? = nil,
            networkType: AdyenManagementContracts1.Companies.Webhooks.Request.Create.NetworkType? = nil,
            password: String? = nil,
            populateSoapActionHeader: Bool? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.communicationFormat = communicationFormat
            self.filterMerchantAccountType = filterMerchantAccountType
            self.filterMerchantAccounts = filterMerchantAccounts
            self.type = type
            self.url = url
            self.acceptsExpiredCertificate = acceptsExpiredCertificate
            self.acceptsSelfSignedCertificate = acceptsSelfSignedCertificate
            self.acceptsUntrustedRootCertificate = acceptsUntrustedRootCertificate
            self.additionalSettings = additionalSettings
            self.description = description
            self.encryptionProtocol = encryptionProtocol
            self.networkType = networkType
            self.password = password
            self.populateSoapActionHeader = populateSoapActionHeader
            self.username = username
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("acceptsExpiredCertificate")
        public var acceptsExpiredCertificate: Bool?
        @Named("acceptsSelfSignedCertificate")
        public var acceptsSelfSignedCertificate: Bool?
        @Named("acceptsUntrustedRootCertificate")
        public var acceptsUntrustedRootCertificate: Bool?
        public var active: Bool?
        @Named("additionalSettings")
        public var additionalSettings: Adyen.Management.AdditionalSettings?
        @Named("communicationFormat")
        public var communicationFormat: AdyenManagementContracts1.Companies.Webhooks.Request.Update.CommunicationFormat?
        public var description: String?
        @Named("encryptionProtocol")
        public var encryptionProtocol: AdyenManagementContracts1.Companies.Webhooks.Request.Update.EncryptionProtocol?
        @Named("filterMerchantAccountType")
        public var filterMerchantAccountType: AdyenManagementContracts1.Companies.Webhooks.Request.Update.FilterMerchantAccountType?
        @Named("filterMerchantAccounts")
        public var filterMerchantAccounts: [String]?
        @Named("networkType")
        public var networkType: AdyenManagementContracts1.Companies.Webhooks.Request.Update.NetworkType?
        public var password: String?
        @Named("populateSoapActionHeader")
        public var populateSoapActionHeader: Bool?
        public var url: String?
        public var username: String?

        public init(
            acceptsExpiredCertificate: Bool? = nil,
            acceptsSelfSignedCertificate: Bool? = nil,
            acceptsUntrustedRootCertificate: Bool? = nil,
            active: Bool? = nil,
            additionalSettings: Adyen.Management.AdditionalSettings? = nil,
            communicationFormat: AdyenManagementContracts1.Companies.Webhooks.Request.Update.CommunicationFormat? = nil,
            description: String? = nil,
            encryptionProtocol: AdyenManagementContracts1.Companies.Webhooks.Request.Update.EncryptionProtocol? = nil,
            filterMerchantAccountType: AdyenManagementContracts1.Companies.Webhooks.Request.Update.FilterMerchantAccountType? = nil,
            filterMerchantAccounts: [String]? = nil,
            networkType: AdyenManagementContracts1.Companies.Webhooks.Request.Update.NetworkType? = nil,
            password: String? = nil,
            populateSoapActionHeader: Bool? = nil,
            url: String? = nil,
            username: String? = nil
        ) {
            self.acceptsExpiredCertificate = acceptsExpiredCertificate
            self.acceptsSelfSignedCertificate = acceptsSelfSignedCertificate
            self.acceptsUntrustedRootCertificate = acceptsUntrustedRootCertificate
            self.active = active
            self.additionalSettings = additionalSettings
            self.communicationFormat = communicationFormat
            self.description = description
            self.encryptionProtocol = encryptionProtocol
            self.filterMerchantAccountType = filterMerchantAccountType
            self.filterMerchantAccounts = filterMerchantAccounts
            self.networkType = networkType
            self.password = password
            self.populateSoapActionHeader = populateSoapActionHeader
            self.url = url
            self.username = username
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        @Named("merchantIds")
        public var merchantIds: [String]?
        public var notification: Adyen.Management.CustomNotification?
        public var types: [String]?

        public init(merchantIds: [String]? = nil, notification: Adyen.Management.CustomNotification? = nil, types: [String]? = nil) {
            self.merchantIds = merchantIds
            self.notification = notification
            self.types = types
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create.CommunicationFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "json": .json
            case "soap": .soap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .json: "json"
        case .soap: "soap"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create.EncryptionProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "TLSv1.2": .tlsv12
            case "TLSv1.3": .tlsv13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .tlsv12: "TLSv1.2"
        case .tlsv13: "TLSv1.3"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create.FilterMerchantAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allAccounts": .allAccounts
            case "excludeAccounts": .excludeAccounts
            case "includeAccounts": .includeAccounts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAccounts: "allAccounts"
        case .excludeAccounts: "excludeAccounts"
        case .includeAccounts: "includeAccounts"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create.NetworkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create {
    public enum CommunicationFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case json
        case soap
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create {
    public enum EncryptionProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case tlsv12
        case tlsv13
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create {
    public enum FilterMerchantAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAccounts
        case excludeAccounts
        case includeAccounts
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create {
    public enum NetworkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case `public`
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "active": active as Any,
                "communicationFormat": communicationFormat as Any,
                "filterMerchantAccountType": filterMerchantAccountType as Any,
                "filterMerchantAccounts": filterMerchantAccounts as Any,
                "type": type as Any,
                "url": url as Any,
                "acceptsExpiredCertificate": acceptsExpiredCertificate as Any,
                "acceptsSelfSignedCertificate": acceptsSelfSignedCertificate as Any,
                "acceptsUntrustedRootCertificate": acceptsUntrustedRootCertificate as Any,
                "additionalSettings": additionalSettings as Any,
                "description": description as Any,
                "encryptionProtocol": encryptionProtocol as Any,
                "networkType": networkType as Any,
                "password": password.map { _ in "hidden" } as Any,
                "populateSoapActionHeader": populateSoapActionHeader as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update.CommunicationFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "json": .json
            case "soap": .soap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .json: "json"
        case .soap: "soap"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update.EncryptionProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "TLSv1.2": .tlsv12
            case "TLSv1.3": .tlsv13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .tlsv12: "TLSv1.2"
        case .tlsv13: "TLSv1.3"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update.FilterMerchantAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allAccounts": .allAccounts
            case "excludeAccounts": .excludeAccounts
            case "includeAccounts": .includeAccounts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAccounts: "allAccounts"
        case .excludeAccounts: "excludeAccounts"
        case .includeAccounts: "includeAccounts"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update.NetworkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update {
    public enum CommunicationFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case json
        case soap
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update {
    public enum EncryptionProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case tlsv12
        case tlsv13
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update {
    public enum FilterMerchantAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAccounts
        case excludeAccounts
        case includeAccounts
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update {
    public enum NetworkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case `public`
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.Webhooks.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acceptsExpiredCertificate": acceptsExpiredCertificate as Any,
                "acceptsSelfSignedCertificate": acceptsSelfSignedCertificate as Any,
                "acceptsUntrustedRootCertificate": acceptsUntrustedRootCertificate as Any,
                "active": active as Any,
                "additionalSettings": additionalSettings as Any,
                "communicationFormat": communicationFormat as Any,
                "description": description as Any,
                "encryptionProtocol": encryptionProtocol as Any,
                "filterMerchantAccountType": filterMerchantAccountType as Any,
                "filterMerchantAccounts": filterMerchantAccounts as Any,
                "networkType": networkType as Any,
                "password": password.map { _ in "hidden" } as Any,
                "populateSoapActionHeader": populateSoapActionHeader as Any,
                "url": url as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}
