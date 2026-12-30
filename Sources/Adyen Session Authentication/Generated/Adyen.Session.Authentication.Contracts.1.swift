public import Adyen_Session_Authentication_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenSessionAuthenticationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AdyenSessionAuthenticationContracts.API.Sessions.Request.Create
            ) async throws(Adyen.Session.Authentication.Failure) -> Adyen.Session.Authentication.AuthenticationSessionResponse
        }
    }
}

extension AdyenSessionAuthenticationContracts.API.Sessions: HTTP.Interface {}

extension AdyenSessionAuthenticationContracts.API.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authe/api/v1/sessions"
        HTTP.Body.json(AdyenSessionAuthenticationContracts.API.Sessions.Request.Create.self)
    }
}

extension AdyenSessionAuthenticationContracts.API.Sessions {
    public enum Request {}
}

extension AdyenSessionAuthenticationContracts.API.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policy: Adyen.Session.Authentication.Policy
        public var product: AdyenSessionAuthenticationContracts.API.Sessions.Request.Create.Product
        @Named("allowOrigin")
        public var allowOrigin: String?

        public init(policy: Adyen.Session.Authentication.Policy, product: AdyenSessionAuthenticationContracts.API.Sessions.Request.Create.Product, allowOrigin: String? = nil) {
            self.policy = policy
            self.product = product
            self.allowOrigin = allowOrigin
        }
    }
}

extension AdyenSessionAuthenticationContracts.API.Sessions.Request.Create.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "onboarding": .onboarding
            case "platform": .platform
            case "bank": .bank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onboarding: "onboarding"
        case .platform: "platform"
        case .bank: "bank"
        case .other(let value): value
        }
    }
}

extension AdyenSessionAuthenticationContracts.API.Sessions.Request.Create {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onboarding
        case platform
        case bank
        case other(String)
    }
}
