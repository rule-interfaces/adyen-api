public import Adyen_Recurring_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenRecurringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenRecurringContracts.API.Disable.RequestValues.CallAsFunction) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.DisableResult
        }
    }
}

extension AdyenRecurringContracts.API.Disable: HTTP.Interface {}

extension AdyenRecurringContracts.API.Disable.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Recurring/v68/disable"
        HTTP.Body.json(AdyenRecurringContracts.API.Disable.RequestValues.CallAsFunction.self)
    }
}

extension AdyenRecurringContracts.API.Disable {
    public enum RequestValues {}
}

extension AdyenRecurringContracts.API.Disable.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("shopperReference")
        public var shopperReference: String
        public var contract: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?

        public init(merchantAccount: String, shopperReference: String, contract: String? = nil, recurringDetailReference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.shopperReference = shopperReference
            self.contract = contract
            self.recurringDetailReference = recurringDetailReference
        }
    }
}
