public import Adyen_A2A_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenA2AContracts.API.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenA2AContracts.API.Payments.Cancel.RequestValues.CallAsFunction) async throws(Adyen.A2A.Failure) -> Adyen.A2A.CancelPaymentResponse
        }
    }
}

extension AdyenA2AContracts.API.Payments.Cancel: HTTP.Interface {}

extension AdyenA2AContracts.API.Payments.Cancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "a2aissuer-api/v1/payments/cancel"
        HTTP.Body.json(AdyenA2AContracts.API.Payments.Cancel.RequestValues.CallAsFunction.self)
    }
}

extension AdyenA2AContracts.API.Payments.Cancel {
    public enum RequestValues {}
}

extension AdyenA2AContracts.API.Payments.Cancel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
