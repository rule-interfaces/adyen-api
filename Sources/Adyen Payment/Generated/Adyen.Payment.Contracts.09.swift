public import Adyen_Payment_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPaymentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetAuthenticationResult: GetAuthenticationResult.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPaymentContracts.API.GetAuthenticationResult.RequestValues.CallAsFunction
            ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.AuthenticationResultResponse
        }
    }
}

extension AdyenPaymentContracts.API.GetAuthenticationResult: HTTP.Interface {}

extension AdyenPaymentContracts.API.GetAuthenticationResult.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/getAuthenticationResult"
        HTTP.Body.json(AdyenPaymentContracts.API.GetAuthenticationResult.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.GetAuthenticationResult {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.GetAuthenticationResult.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("pspReference")
        public var pspReference: String

        public init(merchantAccount: String, pspReference: String) {
            self.merchantAccount = merchantAccount
            self.pspReference = pspReference
        }
    }
}
