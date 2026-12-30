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
    public struct AccountHolders: AccountHolders.Interface, Sendable {
        public protocol Interface {
            var balanceAccounts: AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts { get }
            var taxForms: AdyenConfigurationContracts.API.AccountHolders.TaxForms { get }
            var transactionRules: AdyenConfigurationContracts.API.AccountHolders.TransactionRules { get }
            var taxFormSummary: AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary { get }
            func create(_ request: AdyenConfigurationContracts.API.AccountHolders.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AccountHolder
            func get(id: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AccountHolder
            func update(id: String, _ request: AdyenConfigurationContracts.API.AccountHolders.Request.Update) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AccountHolder
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders: HTTP.Interface {}

extension AdyenConfigurationContracts.API.AccountHolders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/accountHolders"
        HTTP.Body.json(AdyenConfigurationContracts.API.AccountHolders.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/accountHolders"
        \.id
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/accountHolders"
        \.id
        HTTP.Body.json(AdyenConfigurationContracts.API.AccountHolders.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.AccountHolders {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.AccountHolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityId")
        public var legalEntityId: String
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var capabilities: [String: Adyen.Configuration.AccountHolderCapability]?
        @Named("contactDetails")
        public var contactDetails: Adyen.Configuration.ContactDetails?
        public var description: String?
        public var metadata: [String: String]?
        @Named("migratedAccountHolderCode")
        public var migratedAccountHolderCode: String?
        public var reference: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            legalEntityId: String,
            balancePlatform: String? = nil,
            capabilities: [String: Adyen.Configuration.AccountHolderCapability]? = nil,
            contactDetails: Adyen.Configuration.ContactDetails? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            migratedAccountHolderCode: String? = nil,
            reference: String? = nil,
            timeZone: String? = nil
        ) {
            self.legalEntityId = legalEntityId
            self.balancePlatform = balancePlatform
            self.capabilities = capabilities
            self.contactDetails = contactDetails
            self.description = description
            self.metadata = metadata
            self.migratedAccountHolderCode = migratedAccountHolderCode
            self.reference = reference
            self.timeZone = timeZone
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var capabilities: [String: Adyen.Configuration.AccountHolderCapability]?
        @Named("contactDetails")
        public var contactDetails: Adyen.Configuration.ContactDetails?
        public var description: String?
        public var metadata: [String: String]?
        @Named("migratedAccountHolderCode")
        public var migratedAccountHolderCode: String?
        @Named("primaryBalanceAccount")
        public var primaryBalanceAccount: String?
        public var reference: String?
        public var status: AdyenConfigurationContracts.API.AccountHolders.Request.Update.Status?
        @Named("timeZone")
        public var timeZone: String?
        @Named("verificationDeadlines")
        public var verificationDeadlines: [Adyen.Configuration.VerificationDeadline]?

        public init(
            balancePlatform: String? = nil,
            capabilities: [String: Adyen.Configuration.AccountHolderCapability]? = nil,
            contactDetails: Adyen.Configuration.ContactDetails? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            migratedAccountHolderCode: String? = nil,
            primaryBalanceAccount: String? = nil,
            reference: String? = nil,
            status: AdyenConfigurationContracts.API.AccountHolders.Request.Update.Status? = nil,
            timeZone: String? = nil,
            verificationDeadlines: [Adyen.Configuration.VerificationDeadline]? = nil
        ) {
            self.balancePlatform = balancePlatform
            self.capabilities = capabilities
            self.contactDetails = contactDetails
            self.description = description
            self.metadata = metadata
            self.migratedAccountHolderCode = migratedAccountHolderCode
            self.primaryBalanceAccount = primaryBalanceAccount
            self.reference = reference
            self.status = status
            self.timeZone = timeZone
            self.verificationDeadlines = verificationDeadlines
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "closed": .closed
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .closed: "closed"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case suspended
        case other(String)
    }
}
