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
    public struct DisablePermit: DisablePermit.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenRecurringContracts.API.DisablePermit.RequestValues.CallAsFunction) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.DisablePermitResult
        }
    }
}

extension AdyenRecurringContracts.API.DisablePermit: HTTP.Interface {}

extension AdyenRecurringContracts.API.DisablePermit.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Recurring/v68/disablePermit"
        HTTP.Body.json(AdyenRecurringContracts.API.DisablePermit.RequestValues.CallAsFunction.self)
    }
}

extension AdyenRecurringContracts.API.DisablePermit {
    public enum RequestValues {}
}

extension AdyenRecurringContracts.API.DisablePermit.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        public var token: String

        public init(merchantAccount: String, token: String) {
            self.merchantAccount = merchantAccount
            self.token = token
        }
    }
}
