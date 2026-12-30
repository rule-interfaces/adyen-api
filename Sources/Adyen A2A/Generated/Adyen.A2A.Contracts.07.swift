public import Adyen_A2A_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenA2AContracts.API.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ headers: AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunctionHeaders,
                _ request: AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunction
            ) async throws(Adyen.A2A.Failure) -> Adyen.A2A.ConfirmPaymentResponse
        }
    }
}

extension AdyenA2AContracts.API.Payments.Confirm: HTTP.Interface {}

extension AdyenA2AContracts.API.Payments.Confirm.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "a2aissuer-api/v1/payments/confirm"
        HTTP.Header.record(AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunction.self)
    }
}

extension AdyenA2AContracts.API.Payments.Confirm {
    public enum RequestValues {}
}

extension AdyenA2AContracts.API.Payments.Confirm.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var wwwAuthenticate: String?

        public init(wwwAuthenticate: String? = nil) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenA2AContracts.API.Payments.Confirm.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String
        public var token: String

        public init(balanceAccountId: String, token: String) {
            self.balanceAccountId = balanceAccountId
            self.token = token
        }
    }
}

extension AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["WWW-Authenticate"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(wwwAuthenticate: values.wwwAuthenticate)
    }

    public var values: Values { .init(wwwAuthenticate: wwwAuthenticate) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("WWW-Authenticate")
        public var wwwAuthenticate: String?

        public init(wwwAuthenticate: String? = nil) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}
