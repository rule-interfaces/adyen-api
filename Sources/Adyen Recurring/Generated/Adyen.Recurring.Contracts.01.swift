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
    public struct CreatePermit: CreatePermit.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenRecurringContracts.API.CreatePermit.RequestValues.CallAsFunction) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.CreatePermitResult
        }
    }
}

extension AdyenRecurringContracts.API.CreatePermit: HTTP.Interface {}

extension AdyenRecurringContracts.API.CreatePermit.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Recurring/v68/createPermit"
        HTTP.Body.json(AdyenRecurringContracts.API.CreatePermit.RequestValues.CallAsFunction.self)
    }
}

extension AdyenRecurringContracts.API.CreatePermit {
    public enum RequestValues {}
}

extension AdyenRecurringContracts.API.CreatePermit.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        public var permits: [Adyen.Recurring.Permit]
        @Named("recurringDetailReference")
        public var recurringDetailReference: String
        @Named("shopperReference")
        public var shopperReference: String

        public init(merchantAccount: String, permits: [Adyen.Recurring.Permit], recurringDetailReference: String, shopperReference: String) {
            self.merchantAccount = merchantAccount
            self.permits = permits
            self.recurringDetailReference = recurringDetailReference
            self.shopperReference = shopperReference
        }
    }
}
