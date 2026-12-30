public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts2.Merchants.SplitConfigurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var splitLogic: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic { get }
            func update(
                merchantId: String,
                splitConfigurationId: String,
                ruleId: String,
                _ request: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
            func delete(merchantId: String, splitConfigurationId: String, ruleId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
        }
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
        "rules"
        \.ruleId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
        "rules"
        \.ruleId
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var currency: String
        @Named("fundingSource")
        public var fundingSource: String
        @Named("paymentMethod")
        public var paymentMethod: String
        @Named("shopperInteraction")
        public var shopperInteraction: String
        @Named("cardUsageType")
        public var cardUsageType: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update.CardUsageType?

        public init(
            currency: String,
            fundingSource: String,
            paymentMethod: String,
            shopperInteraction: String,
            cardUsageType: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update.CardUsageType? = nil
        ) {
            self.currency = currency
            self.fundingSource = fundingSource
            self.paymentMethod = paymentMethod
            self.shopperInteraction = shopperInteraction
            self.cardUsageType = cardUsageType
        }
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update.CardUsageType {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update {
    public enum CardUsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commercial
        case consumer
        case any
        case other(String)
    }
}
