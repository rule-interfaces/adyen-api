import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitConfigurationRule: Hashable, Sendable, JSON.Coded {
        public var currency: String
        @Named("fundingSource")
        public var fundingSource: Adyen.Management.SplitConfigurationRule.FundingSource
        @Named("paymentMethod")
        public var paymentMethod: String
        @Named("shopperInteraction")
        public var shopperInteraction: Adyen.Management.SplitConfigurationRule.ShopperInteraction
        @Named("splitLogic")
        public var splitLogic: Adyen.Management.SplitConfigurationLogic
        @Named("cardRegion")
        public var cardRegion: Adyen.Management.SplitConfigurationRule.CardRegion?
        @Named("cardUsageType")
        public var cardUsageType: Adyen.Management.SplitConfigurationRule.CardUsageType?
        @Named("ruleId")
        public var ruleId: String?

        public init(
            currency: String,
            fundingSource: Adyen.Management.SplitConfigurationRule.FundingSource,
            paymentMethod: String,
            shopperInteraction: Adyen.Management.SplitConfigurationRule.ShopperInteraction,
            splitLogic: Adyen.Management.SplitConfigurationLogic,
            cardRegion: Adyen.Management.SplitConfigurationRule.CardRegion? = nil,
            cardUsageType: Adyen.Management.SplitConfigurationRule.CardUsageType? = nil,
            ruleId: String? = nil
        ) {
            self.currency = currency
            self.fundingSource = fundingSource
            self.paymentMethod = paymentMethod
            self.shopperInteraction = shopperInteraction
            self.splitLogic = splitLogic
            self.cardRegion = cardRegion
            self.cardUsageType = cardUsageType
            self.ruleId = ruleId
        }
    }
}

extension Adyen.Management.SplitConfigurationRule.CardRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "international": .international
            case "intraEEA": .intraEea
            case "intraRegional": .intraRegional
            case "interRegional": .interRegional
            case "domestic": .domestic
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .international: "international"
        case .intraEea: "intraEEA"
        case .intraRegional: "intraRegional"
        case .interRegional: "interRegional"
        case .domestic: "domestic"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationRule.CardUsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commercial": .commercial
            case "consumer": .consumer
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commercial: "commercial"
        case .consumer: "consumer"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationRule.FundingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charged": .charged
            case "credit": .credit
            case "debit": .debit
            case "deferred_debit": .deferredDebit
            case "prepaid": .prepaid
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charged: "charged"
        case .credit: "credit"
        case .debit: "debit"
        case .deferredDebit: "deferred_debit"
        case .prepaid: "prepaid"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationRule.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "ContAuth": .contAuth
            case "Moto": .moto
            case "POS": .pos
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "Ecommerce"
        case .contAuth: "ContAuth"
        case .moto: "Moto"
        case .pos: "POS"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationRule {
    public enum CardRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case international
        case intraEea
        case intraRegional
        case interRegional
        case domestic
        case any
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationRule {
    public enum CardUsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commercial
        case consumer
        case any
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationRule {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charged
        case credit
        case debit
        case deferredDebit
        case prepaid
        case any
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationRule {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case any
        case other(String)
    }
}
