import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuedCard: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Webhooks.Transactions.IssuedCard.TypeValue.issuedCard)
        public let type: Adyen.Webhooks.Transactions.IssuedCard.TypeValue
        @Named("authorisationType")
        public var authorisationType: String?
        @Named("networkVariant")
        public var networkVariant: Adyen.Webhooks.Transactions.IssuedCard.NetworkVariant?
        @Named("panEntryMode")
        public var panEntryMode: Adyen.Webhooks.Transactions.IssuedCard.PanEntryMode?
        @Named("processingType")
        public var processingType: Adyen.Webhooks.Transactions.IssuedCard.ProcessingType?
        @Named("relayedAuthorisationData")
        public var relayedAuthorisationData: Adyen.Webhooks.Transactions.RelayedAuthorisationData?
        @Named("schemeTraceId")
        public var schemeTraceId: String?
        @Named("schemeUniqueTransactionId")
        public var schemeUniqueTransactionId: String?
        @Named("threeDSecure")
        public var threeDSecure: Adyen.Webhooks.Transactions.ThreeDSecure?
        @Named("validationFacts")
        public var validationFacts: [Adyen.Webhooks.Transactions.TransferNotificationValidationFact]?

        public init(
            authorisationType: String? = nil,
            networkVariant: Adyen.Webhooks.Transactions.IssuedCard.NetworkVariant? = nil,
            panEntryMode: Adyen.Webhooks.Transactions.IssuedCard.PanEntryMode? = nil,
            processingType: Adyen.Webhooks.Transactions.IssuedCard.ProcessingType? = nil,
            relayedAuthorisationData: Adyen.Webhooks.Transactions.RelayedAuthorisationData? = nil,
            schemeTraceId: String? = nil,
            schemeUniqueTransactionId: String? = nil,
            threeDSecure: Adyen.Webhooks.Transactions.ThreeDSecure? = nil,
            validationFacts: [Adyen.Webhooks.Transactions.TransferNotificationValidationFact]? = nil
        ) {
            self.authorisationType = authorisationType
            self.networkVariant = networkVariant
            self.panEntryMode = panEntryMode
            self.processingType = processingType
            self.relayedAuthorisationData = relayedAuthorisationData
            self.schemeTraceId = schemeTraceId
            self.schemeUniqueTransactionId = schemeUniqueTransactionId
            self.threeDSecure = threeDSecure
            self.validationFacts = validationFacts
            self.type = .issuedCard
        }

        private init(
            type: Adyen.Webhooks.Transactions.IssuedCard.TypeValue,
            authorisationType: String?,
            networkVariant: Adyen.Webhooks.Transactions.IssuedCard.NetworkVariant?,
            panEntryMode: Adyen.Webhooks.Transactions.IssuedCard.PanEntryMode?,
            processingType: Adyen.Webhooks.Transactions.IssuedCard.ProcessingType?,
            relayedAuthorisationData: Adyen.Webhooks.Transactions.RelayedAuthorisationData?,
            schemeTraceId: String?,
            schemeUniqueTransactionId: String?,
            threeDSecure: Adyen.Webhooks.Transactions.ThreeDSecure?,
            validationFacts: [Adyen.Webhooks.Transactions.TransferNotificationValidationFact]?
        ) {
            self.type = type
            self.authorisationType = authorisationType
            self.networkVariant = networkVariant
            self.panEntryMode = panEntryMode
            self.processingType = processingType
            self.relayedAuthorisationData = relayedAuthorisationData
            self.schemeTraceId = schemeTraceId
            self.schemeUniqueTransactionId = schemeUniqueTransactionId
            self.threeDSecure = threeDSecure
            self.validationFacts = validationFacts
        }
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard.NetworkVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "maestro_us": .maestroUs
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maestroUs: "maestro_us"
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard.PanEntryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chip": .chip
            case "cof": .cof
            case "contactless": .contactless
            case "ecommerce": .ecommerce
            case "magstripe": .magstripe
            case "manual": .manual
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chip: "chip"
        case .cof: "cof"
        case .contactless: "contactless"
        case .ecommerce: "ecommerce"
        case .magstripe: "magstripe"
        case .manual: "manual"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmWithdraw": .atmWithdraw
            case "balanceInquiry": .balanceInquiry
            case "ecommerce": .ecommerce
            case "moto": .moto
            case "pos": .pos
            case "purchaseWithCashback": .purchaseWithCashback
            case "recurring": .recurring
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmWithdraw: "atmWithdraw"
        case .balanceInquiry: "balanceInquiry"
        case .ecommerce: "ecommerce"
        case .moto: "moto"
        case .pos: "pos"
        case .purchaseWithCashback: "purchaseWithCashback"
        case .recurring: "recurring"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transactions.IssuedCard {
    public enum NetworkVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maestroUs
        case mastercard
        case visa
        case other(String)
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard {
    public enum PanEntryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chip
        case cof
        case contactless
        case ecommerce
        case magstripe
        case manual
        case token
        case other(String)
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmWithdraw
        case balanceInquiry
        case ecommerce
        case moto
        case pos
        case purchaseWithCashback
        case recurring
        case token
        case other(String)
    }
}

extension Adyen.Webhooks.Transactions.IssuedCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuedCard
    }
}
