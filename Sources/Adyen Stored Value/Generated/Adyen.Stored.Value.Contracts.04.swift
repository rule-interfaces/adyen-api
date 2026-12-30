public import Adyen_Stored_Value_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenStoredValueContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Load: Load.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueLoadResponse
        }
    }
}

extension AdyenStoredValueContracts.API.Load: HTTP.Interface {}

extension AdyenStoredValueContracts.API.Load.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/StoredValue/v46/load"
        HTTP.Body.json(AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.self)
    }
}

extension AdyenStoredValueContracts.API.Load {
    public enum RequestValues {}
}

extension AdyenStoredValueContracts.API.Load.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Stored.Value.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentMethod")
        public var paymentMethod: [String: String]
        public var reference: String
        @Named("loadType")
        public var loadType: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.LoadType?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.ShopperInteraction?
        @Named("shopperReference")
        public var shopperReference: String?
        public var store: String?

        public init(
            amount: Adyen.Stored.Value.Amount,
            merchantAccount: String,
            paymentMethod: [String: String],
            reference: String,
            loadType: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.LoadType? = nil,
            recurringDetailReference: String? = nil,
            shopperInteraction: AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.ShopperInteraction? = nil,
            shopperReference: String? = nil,
            store: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentMethod = paymentMethod
            self.reference = reference
            self.loadType = loadType
            self.recurringDetailReference = recurringDetailReference
            self.shopperInteraction = shopperInteraction
            self.shopperReference = shopperReference
            self.store = store
        }
    }
}

extension AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.LoadType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchandiseReturn": .merchandiseReturn
            case "load": .load
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchandiseReturn: "merchandiseReturn"
        case .load: "load"
        case .other(let value): value
        }
    }
}

extension AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction.ShopperInteraction {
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

extension AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction {
    public enum LoadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchandiseReturn
        case load
        case other(String)
    }
}

extension AdyenStoredValueContracts.API.Load.RequestValues.CallAsFunction {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}
