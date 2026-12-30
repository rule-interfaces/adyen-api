public import Adyen_Configuration_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkTokens: NetworkTokens.Interface, Sendable {
        public protocol Interface {
            func get(networkTokenId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GetNetworkTokenResponse
            func update(networkTokenId: String, _ request: AdyenConfigurationContracts.API.NetworkTokens.Request.Update) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.NetworkTokens: HTTP.Interface {}

extension AdyenConfigurationContracts.API.NetworkTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/networkTokens"
        \.networkTokenId
    }
}

extension AdyenConfigurationContracts.API.NetworkTokens.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/networkTokens"
        \.networkTokenId
        HTTP.Body.json(AdyenConfigurationContracts.API.NetworkTokens.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.NetworkTokens {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.NetworkTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: AdyenConfigurationContracts.API.NetworkTokens.Request.Update.Status?

        public init(status: AdyenConfigurationContracts.API.NetworkTokens.Request.Update.Status? = nil) {
            self.status = status
        }
    }
}

extension AdyenConfigurationContracts.API.NetworkTokens.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.NetworkTokens.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case closed
        case other(String)
    }
}
