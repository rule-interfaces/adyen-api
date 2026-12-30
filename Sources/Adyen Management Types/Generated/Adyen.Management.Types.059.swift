import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("communicationFormat")
        public var communicationFormat: Adyen.Management.Webhook.CommunicationFormat
        public var type: String
        public var url: String
        @Named("_links")
        public var links: Adyen.Management.WebhookLinks?
        @Named("acceptsExpiredCertificate")
        public var acceptsExpiredCertificate: Bool?
        @Named("acceptsSelfSignedCertificate")
        public var acceptsSelfSignedCertificate: Bool?
        @Named("acceptsUntrustedRootCertificate")
        public var acceptsUntrustedRootCertificate: Bool?
        @Named("accountReference")
        public var accountReference: String?
        @Named("additionalSettings")
        public var additionalSettings: Adyen.Management.AdditionalSettingsResponse?
        @Named("certificateAlias")
        public var certificateAlias: String?
        public var description: String?
        @Named("encryptionProtocol")
        public var encryptionProtocol: Adyen.Management.Webhook.EncryptionProtocol?
        @Named("filterMerchantAccountType")
        public var filterMerchantAccountType: Adyen.Management.Webhook.FilterMerchantAccountType?
        @Named("filterMerchantAccounts")
        public var filterMerchantAccounts: [String]?
        @Named("hasError")
        public var hasError: Bool?
        @Named("hasPassword")
        public var hasPassword: Bool?
        @Named("hmacKeyCheckValue")
        public var hmacKeyCheckValue: String?
        public var id: String?
        @Named("networkType")
        public var networkType: Adyen.Management.Webhook.NetworkType?
        @Named("populateSoapActionHeader")
        public var populateSoapActionHeader: Bool?
        public var username: String?

        public init(
            active: Bool,
            communicationFormat: Adyen.Management.Webhook.CommunicationFormat,
            type: String,
            url: String,
            links: Adyen.Management.WebhookLinks? = nil,
            acceptsExpiredCertificate: Bool? = nil,
            acceptsSelfSignedCertificate: Bool? = nil,
            acceptsUntrustedRootCertificate: Bool? = nil,
            accountReference: String? = nil,
            additionalSettings: Adyen.Management.AdditionalSettingsResponse? = nil,
            certificateAlias: String? = nil,
            description: String? = nil,
            encryptionProtocol: Adyen.Management.Webhook.EncryptionProtocol? = nil,
            filterMerchantAccountType: Adyen.Management.Webhook.FilterMerchantAccountType? = nil,
            filterMerchantAccounts: [String]? = nil,
            hasError: Bool? = nil,
            hasPassword: Bool? = nil,
            hmacKeyCheckValue: String? = nil,
            id: String? = nil,
            networkType: Adyen.Management.Webhook.NetworkType? = nil,
            populateSoapActionHeader: Bool? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.communicationFormat = communicationFormat
            self.type = type
            self.url = url
            self.links = links
            self.acceptsExpiredCertificate = acceptsExpiredCertificate
            self.acceptsSelfSignedCertificate = acceptsSelfSignedCertificate
            self.acceptsUntrustedRootCertificate = acceptsUntrustedRootCertificate
            self.accountReference = accountReference
            self.additionalSettings = additionalSettings
            self.certificateAlias = certificateAlias
            self.description = description
            self.encryptionProtocol = encryptionProtocol
            self.filterMerchantAccountType = filterMerchantAccountType
            self.filterMerchantAccounts = filterMerchantAccounts
            self.hasError = hasError
            self.hasPassword = hasPassword
            self.hmacKeyCheckValue = hmacKeyCheckValue
            self.id = id
            self.networkType = networkType
            self.populateSoapActionHeader = populateSoapActionHeader
            self.username = username
        }
    }
}

extension Adyen.Management.Webhook.CommunicationFormat {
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

extension Adyen.Management.Webhook.EncryptionProtocol {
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

extension Adyen.Management.Webhook.FilterMerchantAccountType {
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

extension Adyen.Management.Webhook.NetworkType {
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

extension Adyen.Management.Webhook {
    public enum CommunicationFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case json
        case soap
        case other(String)
    }
}

extension Adyen.Management.Webhook {
    public enum EncryptionProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case tlsv12
        case tlsv13
        case other(String)
    }
}

extension Adyen.Management.Webhook {
    public enum FilterMerchantAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAccounts
        case excludeAccounts
        case includeAccounts
        case other(String)
    }
}

extension Adyen.Management.Webhook {
    public enum NetworkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case `public`
        case other(String)
    }
}
