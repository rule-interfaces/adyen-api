import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        public var id: String
        public var balances: [Adyen.Webhooks.Configuration.Balance]?
        @Named("defaultCurrencyCode")
        public var defaultCurrencyCode: String?
        public var description: String?
        public var metadata: [String: String]?
        @Named("migratedAccountCode")
        public var migratedAccountCode: String?
        @Named("platformPaymentConfiguration")
        public var platformPaymentConfiguration: Adyen.Webhooks.Configuration.PlatformPaymentConfiguration?
        public var reference: String?
        public var status: Adyen.Webhooks.Configuration.BalanceAccount.Status?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accountHolderId: String,
            id: String,
            balances: [Adyen.Webhooks.Configuration.Balance]? = nil,
            defaultCurrencyCode: String? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            migratedAccountCode: String? = nil,
            platformPaymentConfiguration: Adyen.Webhooks.Configuration.PlatformPaymentConfiguration? = nil,
            reference: String? = nil,
            status: Adyen.Webhooks.Configuration.BalanceAccount.Status? = nil,
            timeZone: String? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.id = id
            self.balances = balances
            self.defaultCurrencyCode = defaultCurrencyCode
            self.description = description
            self.metadata = metadata
            self.migratedAccountCode = migratedAccountCode
            self.platformPaymentConfiguration = platformPaymentConfiguration
            self.reference = reference
            self.status = status
            self.timeZone = timeZone
        }
    }
}

extension Adyen.Webhooks.Configuration.BalanceAccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "closed": .closed
            case "inactive": .inactive
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .closed: "closed"
        case .inactive: "inactive"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.BalanceAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}
