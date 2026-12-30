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
    public struct ListRecurringDetails: ListRecurringDetails.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenRecurringContracts.API.ListRecurringDetails.RequestValues.CallAsFunction
            ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.RecurringDetailsResult
        }
    }
}

extension AdyenRecurringContracts.API.ListRecurringDetails: HTTP.Interface {}

extension AdyenRecurringContracts.API.ListRecurringDetails.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Recurring/v68/listRecurringDetails"
        HTTP.Body.json(AdyenRecurringContracts.API.ListRecurringDetails.RequestValues.CallAsFunction.self)
    }
}

extension AdyenRecurringContracts.API.ListRecurringDetails {
    public enum RequestValues {}
}

extension AdyenRecurringContracts.API.ListRecurringDetails.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("shopperReference")
        public var shopperReference: String
        public var recurring: Adyen.Recurring.RecurringContract?

        public init(merchantAccount: String, shopperReference: String, recurring: Adyen.Recurring.RecurringContract? = nil) {
            self.merchantAccount = merchantAccount
            self.shopperReference = shopperReference
            self.recurring = recurring
        }
    }
}
