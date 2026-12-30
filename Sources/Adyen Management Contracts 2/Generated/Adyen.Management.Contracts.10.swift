public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts2.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SplitConfigurations: SplitConfigurations.Interface, Sendable {
        public protocol Interface {
            var rules: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules { get }
            func list(merchantId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfigurationList
            func create(
                merchantId: String,
                _ request: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
            func get(merchantId: String, splitConfigurationId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
            func createRule(
                merchantId: String,
                splitConfigurationId: String,
                _ request: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
            func update(
                merchantId: String,
                splitConfigurationId: String,
                _ request: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
            func delete(merchantId: String, splitConfigurationId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
        }
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.SplitConfigurations.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.CreateRule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.self)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.SplitConfigurations.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var rules: [Adyen.Management.SplitConfigurationRule]
        @Named("splitConfigurationId")
        public var splitConfigurationId: String?

        public init(description: String, rules: [Adyen.Management.SplitConfigurationRule], splitConfigurationId: String? = nil) {
            self.description = description
            self.rules = rules
            self.splitConfigurationId = splitConfigurationId
        }
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRule: Hashable, Sendable, JSON.Coded {
        public var currency: String
        @Named("fundingSource")
        public var fundingSource: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.FundingSource
        @Named("paymentMethod")
        public var paymentMethod: String
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.ShopperInteraction
        @Named("splitLogic")
        public var splitLogic: Adyen.Management.SplitConfigurationLogic
        @Named("cardRegion")
        public var cardRegion: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardRegion?
        @Named("cardUsageType")
        public var cardUsageType: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardUsageType?
        @Named("ruleId")
        public var ruleId: String?

        public init(
            currency: String,
            fundingSource: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.FundingSource,
            paymentMethod: String,
            shopperInteraction: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.ShopperInteraction,
            splitLogic: Adyen.Management.SplitConfigurationLogic,
            cardRegion: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardRegion? = nil,
            cardUsageType: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardUsageType? = nil,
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardRegion {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardUsageType {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.FundingSource {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.ShopperInteraction {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule {
    public enum CardUsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commercial
        case consumer
        case any
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case any
        case other(String)
    }
}
