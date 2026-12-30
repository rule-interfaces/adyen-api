public import Adyen_Bin_Lookup_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenBinLookupContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetCostEstimate: GetCostEstimate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction) async throws(Adyen.Bin.Lookup.Failure) -> Adyen.Bin.Lookup.CostEstimateResponse
        }
    }
}

extension AdyenBinLookupContracts.API.GetCostEstimate: HTTP.Interface {}

extension AdyenBinLookupContracts.API.GetCostEstimate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/BinLookup/v54/getCostEstimate"
        HTTP.Body.json(AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction.self)
    }
}

extension AdyenBinLookupContracts.API.GetCostEstimate {
    public enum RequestValues {}
}

extension AdyenBinLookupContracts.API.GetCostEstimate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Bin.Lookup.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var assumptions: Adyen.Bin.Lookup.CostEstimateAssumptions?
        @Named("cardNumber")
        public var cardNumber: String?
        @Named("encryptedCardNumber")
        public var encryptedCardNumber: String?
        @Named("merchantDetails")
        public var merchantDetails: Adyen.Bin.Lookup.MerchantDetails?
        public var recurring: Adyen.Bin.Lookup.Recurring?
        @Named("selectedRecurringDetailReference")
        public var selectedRecurringDetailReference: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction.ShopperInteraction?
        @Named("shopperReference")
        public var shopperReference: String?

        public init(
            amount: Adyen.Bin.Lookup.Amount,
            merchantAccount: String,
            assumptions: Adyen.Bin.Lookup.CostEstimateAssumptions? = nil,
            cardNumber: String? = nil,
            encryptedCardNumber: String? = nil,
            merchantDetails: Adyen.Bin.Lookup.MerchantDetails? = nil,
            recurring: Adyen.Bin.Lookup.Recurring? = nil,
            selectedRecurringDetailReference: String? = nil,
            shopperInteraction: AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction.ShopperInteraction? = nil,
            shopperReference: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.assumptions = assumptions
            self.cardNumber = cardNumber
            self.encryptedCardNumber = encryptedCardNumber
            self.merchantDetails = merchantDetails
            self.recurring = recurring
            self.selectedRecurringDetailReference = selectedRecurringDetailReference
            self.shopperInteraction = shopperInteraction
            self.shopperReference = shopperReference
        }
    }
}

extension AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "ContAuth": .contAuth
            case "Moto": .moto
            case "POS": .pos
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
        case .other(let value): value
        }
    }
}

extension AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "amount": amount as Any,
                "merchantAccount": merchantAccount as Any,
                "assumptions": assumptions as Any,
                "cardNumber": cardNumber.map { _ in "hidden" } as Any,
                "encryptedCardNumber": encryptedCardNumber.map { _ in "hidden" } as Any,
                "merchantDetails": merchantDetails as Any,
                "recurring": recurring as Any,
                "selectedRecurringDetailReference": selectedRecurringDetailReference as Any,
                "shopperInteraction": shopperInteraction as Any,
                "shopperReference": shopperReference as Any,
            ],
            displayStyle: .struct
        )
    }
}
