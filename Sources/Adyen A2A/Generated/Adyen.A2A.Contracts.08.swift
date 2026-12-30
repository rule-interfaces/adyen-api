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
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenA2AContracts.API.Payments.Details.Request.Create) async throws(Adyen.A2A.Failure) -> Adyen.A2A.PaymentDetailsResponse
        }
    }
}

extension AdyenA2AContracts.API.Payments.Details: HTTP.Interface {}

extension AdyenA2AContracts.API.Payments.Details.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "a2aissuer-api/v1/payments/details"
        HTTP.Body.json(AdyenA2AContracts.API.Payments.Details.Request.Create.self)
    }
}

extension AdyenA2AContracts.API.Payments.Details {
    public enum Request {}
}

extension AdyenA2AContracts.API.Payments.Details.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let method: AdyenA2AContracts.API.Payments.Details.Request.Create.Method
        public var payload: String
        public var source: AdyenA2AContracts.API.Payments.Details.Request.Create.Source

        public init(payload: String, source: AdyenA2AContracts.API.Payments.Details.Request.Create.Source) {
            self.payload = payload
            self.source = source
            self.method = .ideal
        }

        private init(method: AdyenA2AContracts.API.Payments.Details.Request.Create.Method, payload: String, source: AdyenA2AContracts.API.Payments.Details.Request.Create.Source) {
            self.method = method
            self.payload = payload
            self.source = source
        }
    }
}

extension AdyenA2AContracts.API.Payments.Details.Request.Create.Method {
    public var description: String { rawValue }
}

extension AdyenA2AContracts.API.Payments.Details.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "qr": .qr
            case "pushNotification": .pushNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .qr: "qr"
        case .pushNotification: "pushNotification"
        case .other(let value): value
        }
    }
}

extension AdyenA2AContracts.API.Payments.Details.Request.Create {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ideal
    }
}

extension AdyenA2AContracts.API.Payments.Details.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case qr
        case pushNotification
        case other(String)
    }
}
