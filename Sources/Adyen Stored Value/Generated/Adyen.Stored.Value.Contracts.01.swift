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
    public struct ChangeStatus: ChangeStatus.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction
            ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueStatusChangeResponse
        }
    }
}

extension AdyenStoredValueContracts.API.ChangeStatus: HTTP.Interface {}

extension AdyenStoredValueContracts.API.ChangeStatus.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/StoredValue/v46/changeStatus"
        HTTP.Body.json(AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.self)
    }
}

extension AdyenStoredValueContracts.API.ChangeStatus {
    public enum RequestValues {}
}

extension AdyenStoredValueContracts.API.ChangeStatus.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentMethod")
        public var paymentMethod: [String: String]
        public var reference: String
        public var status: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.Status
        public var amount: Adyen.Stored.Value.Amount?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.ShopperInteraction?
        @Named("shopperReference")
        public var shopperReference: String?
        public var store: String?

        public init(
            merchantAccount: String,
            paymentMethod: [String: String],
            reference: String,
            status: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.Status,
            amount: Adyen.Stored.Value.Amount? = nil,
            recurringDetailReference: String? = nil,
            shopperInteraction: AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.ShopperInteraction? = nil,
            shopperReference: String? = nil,
            store: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.paymentMethod = paymentMethod
            self.reference = reference
            self.status = status
            self.amount = amount
            self.recurringDetailReference = recurringDetailReference
            self.shopperInteraction = shopperInteraction
            self.shopperReference = shopperReference
            self.store = store
        }
    }
}

extension AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.ShopperInteraction {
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

extension AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension AdyenStoredValueContracts.API.ChangeStatus.RequestValues.CallAsFunction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
