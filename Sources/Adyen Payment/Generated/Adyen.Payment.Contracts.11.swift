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
    public struct Retrieve3ds2Result: Retrieve3ds2Result.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.Retrieve3ds2Result.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ThreeDS2ResultResponse
        }
    }
}

extension AdyenPaymentContracts.API.Retrieve3ds2Result: HTTP.Interface {}

extension AdyenPaymentContracts.API.Retrieve3ds2Result.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/retrieve3ds2Result"
        HTTP.Body.json(AdyenPaymentContracts.API.Retrieve3ds2Result.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.Retrieve3ds2Result {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.Retrieve3ds2Result.RequestValues {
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
