import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuedCard: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Webhooks.Transfers.IssuedCard.TypeValue.issuedCard)
        public let type: Adyen.Webhooks.Transfers.IssuedCard.TypeValue
        @Named("authorisationType")
        public var authorisationType: String?
        @Named("networkVariant")
        public var networkVariant: Adyen.Webhooks.Transfers.IssuedCard.NetworkVariant?
        @Named("panEntryMode")
        public var panEntryMode: Adyen.Webhooks.Transfers.IssuedCard.PanEntryMode?
        @Named("processingType")
        public var processingType: Adyen.Webhooks.Transfers.IssuedCard.ProcessingType?
        @Named("relayedAuthorisationData")
        public var relayedAuthorisationData: Adyen.Webhooks.Transfers.RelayedAuthorisationData?
        @Named("schemeTraceId")
        public var schemeTraceId: String?
        @Named("schemeUniqueTransactionId")
        public var schemeUniqueTransactionId: String?
        @Named("threeDSecure")
        public var threeDSecure: Adyen.Webhooks.Transfers.ThreeDSecure?
        @Named("validationFacts")
        public var validationFacts: [Adyen.Webhooks.Transfers.TransferNotificationValidationFact]?

        public init(
            authorisationType: String? = nil,
            networkVariant: Adyen.Webhooks.Transfers.IssuedCard.NetworkVariant? = nil,
            panEntryMode: Adyen.Webhooks.Transfers.IssuedCard.PanEntryMode? = nil,
            processingType: Adyen.Webhooks.Transfers.IssuedCard.ProcessingType? = nil,
            relayedAuthorisationData: Adyen.Webhooks.Transfers.RelayedAuthorisationData? = nil,
            schemeTraceId: String? = nil,
            schemeUniqueTransactionId: String? = nil,
            threeDSecure: Adyen.Webhooks.Transfers.ThreeDSecure? = nil,
            validationFacts: [Adyen.Webhooks.Transfers.TransferNotificationValidationFact]? = nil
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
            type: Adyen.Webhooks.Transfers.IssuedCard.TypeValue,
            authorisationType: String?,
            networkVariant: Adyen.Webhooks.Transfers.IssuedCard.NetworkVariant?,
            panEntryMode: Adyen.Webhooks.Transfers.IssuedCard.PanEntryMode?,
            processingType: Adyen.Webhooks.Transfers.IssuedCard.ProcessingType?,
            relayedAuthorisationData: Adyen.Webhooks.Transfers.RelayedAuthorisationData?,
            schemeTraceId: String?,
            schemeUniqueTransactionId: String?,
            threeDSecure: Adyen.Webhooks.Transfers.ThreeDSecure?,
            validationFacts: [Adyen.Webhooks.Transfers.TransferNotificationValidationFact]?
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

extension Adyen.Webhooks.Transfers.IssuedCard.NetworkVariant {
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

extension Adyen.Webhooks.Transfers.IssuedCard.PanEntryMode {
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

extension Adyen.Webhooks.Transfers.IssuedCard.ProcessingType {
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

extension Adyen.Webhooks.Transfers.IssuedCard.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.IssuedCard {
    public enum NetworkVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maestroUs
        case mastercard
        case visa
        case other(String)
    }
}

extension Adyen.Webhooks.Transfers.IssuedCard {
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

extension Adyen.Webhooks.Transfers.IssuedCard {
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

extension Adyen.Webhooks.Transfers.IssuedCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuedCard
    }
}
