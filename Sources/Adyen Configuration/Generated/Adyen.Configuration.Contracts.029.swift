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
    public struct PaymentInstruments: PaymentInstruments.Interface, Sendable {
        public protocol Interface {
            var reveal: AdyenConfigurationContracts.API.PaymentInstruments.Reveal { get }
            var authorisedCardUsers: AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers { get }
            var networkTokenActivationData: AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData { get }
            var networkTokens: AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokens { get }
            var transactionRules: AdyenConfigurationContracts.API.PaymentInstruments.TransactionRules { get }
            func create(_ request: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrument
            func get(paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrument
            func update(
                paymentInstrumentId: String,
                _ request: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.UpdatePaymentInstrument
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PaymentInstruments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/paymentInstruments"
        HTTP.Body.json(AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        HTTP.Body.json(AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String
        @Named("issuingCountryCode")
        public var issuingCountryCode: String
        public var type: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.TypeValue
        @Named("bankAccount")
        public var bankAccount: Adyen.Configuration.BankAccountModel?
        public var card: Adyen.Configuration.CardInfo?
        public var description: String?
        @Named("paymentInstrumentGroupId")
        public var paymentInstrumentGroupId: String?
        public var reference: String?
        public var status: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.Status?
        @Named("statusComment")
        public var statusComment: String?
        @Named("statusReason")
        public var statusReason: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.StatusReason?

        @inline(never)
        public init(
            balanceAccountId: String,
            issuingCountryCode: String,
            type: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.TypeValue,
            bankAccount: Adyen.Configuration.BankAccountModel? = nil,
            card: Adyen.Configuration.CardInfo? = nil,
            description: String? = nil,
            paymentInstrumentGroupId: String? = nil,
            reference: String? = nil,
            status: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.Status? = nil,
            statusComment: String? = nil,
            statusReason: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.StatusReason? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.issuingCountryCode = issuingCountryCode
            self.type = type
            self.bankAccount = bankAccount
            self.card = card
            self.description = description
            self.paymentInstrumentGroupId = paymentInstrumentGroupId
            self.reference = reference
            self.status = status
            self.statusComment = statusComment
            self.statusReason = statusReason
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        public var card: Adyen.Configuration.CardInfo?
        public var status: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.Status?
        @Named("statusComment")
        public var statusComment: String?
        @Named("statusReason")
        public var statusReason: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.StatusReason?

        @inline(never)
        public init(
            balanceAccountId: String? = nil,
            card: Adyen.Configuration.CardInfo? = nil,
            status: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.Status? = nil,
            statusComment: String? = nil,
            statusReason: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.StatusReason? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.card = card
            self.status = status
            self.statusComment = statusComment
            self.statusReason = statusReason
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.Status {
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

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.StatusReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountClosure": .accountClosure
            case "damaged": .damaged
            case "endOfLife": .endOfLife
            case "expired": .expired
            case "lost": .lost
            case "other": .other
            case "stolen": .stolen
            case "suspectedFraud": .suspectedFraud
            case "transactionRule": .transactionRule
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosure: "accountClosure"
        case .damaged: "damaged"
        case .endOfLife: "endOfLife"
        case .expired: "expired"
        case .lost: "lost"
        case .other: "other"
        case .stolen: "stolen"
        case .suspectedFraud: "suspectedFraud"
        case .transactionRule: "transactionRule"
        case .otherValue(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankAccount": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bankAccount"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Create {
    public enum StatusReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosure
        case damaged
        case endOfLife
        case expired
        case lost
        case other
        case stolen
        case suspectedFraud
        case transactionRule
        case otherValue(String)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.Status {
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

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.StatusReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountClosure": .accountClosure
            case "damaged": .damaged
            case "endOfLife": .endOfLife
            case "expired": .expired
            case "lost": .lost
            case "other": .other
            case "stolen": .stolen
            case "suspectedFraud": .suspectedFraud
            case "transactionRule": .transactionRule
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosure: "accountClosure"
        case .damaged: "damaged"
        case .endOfLife: "endOfLife"
        case .expired: "expired"
        case .lost: "lost"
        case .other: "other"
        case .stolen: "stolen"
        case .suspectedFraud: "suspectedFraud"
        case .transactionRule: "transactionRule"
        case .otherValue(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.Request.Update {
    public enum StatusReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosure
        case damaged
        case endOfLife
        case expired
        case lost
        case other
        case stolen
        case suspectedFraud
        case transactionRule
        case otherValue(String)
    }
}
