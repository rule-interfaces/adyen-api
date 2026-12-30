import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("legalEntityId")
        public var legalEntityId: String
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var capabilities: [String: Adyen.Webhooks.Configuration.AccountHolderCapability]?
        @Named("contactDetails")
        public var contactDetails: Adyen.Webhooks.Configuration.ContactDetails?
        public var description: String?
        public var metadata: [String: String]?
        @Named("migratedAccountHolderCode")
        public var migratedAccountHolderCode: String?
        @Named("primaryBalanceAccount")
        public var primaryBalanceAccount: String?
        public var reference: String?
        public var status: Adyen.Webhooks.Configuration.AccountHolder.Status?
        @Named("timeZone")
        public var timeZone: String?
        @Named("verificationDeadlines")
        public var verificationDeadlines: [Adyen.Webhooks.Configuration.VerificationDeadline]?

        public init(
            id: String,
            legalEntityId: String,
            balancePlatform: String? = nil,
            capabilities: [String: Adyen.Webhooks.Configuration.AccountHolderCapability]? = nil,
            contactDetails: Adyen.Webhooks.Configuration.ContactDetails? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            migratedAccountHolderCode: String? = nil,
            primaryBalanceAccount: String? = nil,
            reference: String? = nil,
            status: Adyen.Webhooks.Configuration.AccountHolder.Status? = nil,
            timeZone: String? = nil,
            verificationDeadlines: [Adyen.Webhooks.Configuration.VerificationDeadline]? = nil
        ) {
            self.id = id
            self.legalEntityId = legalEntityId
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

extension Adyen.Webhooks.Configuration.AccountHolder.Status {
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

extension Adyen.Webhooks.Configuration.AccountHolder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case suspended
        case other(String)
    }
}
