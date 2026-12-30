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
    public struct BalanceAccounts: BalanceAccounts.Interface, Sendable {
        public protocol Interface {
            var sweeps: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps { get }
            var payoutSchedules: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules { get }
            var recurringTopUps: AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps { get }
            var paymentInstruments: AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments { get }
            var transactionRules: AdyenConfigurationContracts.API.BalanceAccounts.TransactionRules { get }
            var transferLimits: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits { get }
            func create(_ request: AdyenConfigurationContracts.API.BalanceAccounts.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccount
            func closeSalesDay(balanceAccountId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.CloseSalesDayResponse
            func get(balanceAccountId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccount
            func update(
                balanceAccountId: String,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalanceAccount
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balanceAccounts"
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.CloseSalesDay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "closeSalesDay"
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        @Named("defaultCurrencyCode")
        public var defaultCurrencyCode: String?
        public var description: String?
        public var metadata: [String: String]?
        @Named("migratedAccountCode")
        public var migratedAccountCode: String?
        @Named("platformPaymentConfiguration")
        public var platformPaymentConfiguration: Adyen.Configuration.PlatformPaymentConfiguration?
        public var reference: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accountHolderId: String,
            defaultCurrencyCode: String? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            migratedAccountCode: String? = nil,
            platformPaymentConfiguration: Adyen.Configuration.PlatformPaymentConfiguration? = nil,
            reference: String? = nil,
            timeZone: String? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.defaultCurrencyCode = defaultCurrencyCode
            self.description = description
            self.metadata = metadata
            self.migratedAccountCode = migratedAccountCode
            self.platformPaymentConfiguration = platformPaymentConfiguration
            self.reference = reference
            self.timeZone = timeZone
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String?
        public var description: String?
        public var metadata: [String: String]?
        @Named("platformPaymentConfiguration")
        public var platformPaymentConfiguration: Adyen.Configuration.PlatformPaymentConfiguration?
        public var reference: String?
        public var status: AdyenConfigurationContracts.API.BalanceAccounts.Request.Update.Status?
        @Named("timeZone")
        public var timeZone: String?

        public init(
            accountHolderId: String? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            platformPaymentConfiguration: Adyen.Configuration.PlatformPaymentConfiguration? = nil,
            reference: String? = nil,
            status: AdyenConfigurationContracts.API.BalanceAccounts.Request.Update.Status? = nil,
            timeZone: String? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.description = description
            self.metadata = metadata
            self.platformPaymentConfiguration = platformPaymentConfiguration
            self.reference = reference
            self.status = status
            self.timeZone = timeZone
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Request.Update.Status {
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

extension AdyenConfigurationContracts.API.BalanceAccounts.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}
