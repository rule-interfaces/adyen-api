public import Adyen_A2A_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenA2AContracts.API.Ideal.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthLink: AuthLink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenA2AContracts.API.Ideal.Profile.AuthLink.Request.Create) async throws(Adyen.A2A.Failure) -> Adyen.A2A.IdealAuthLinkResponse
        }
    }
}

extension AdyenA2AContracts.API.Ideal.Profile.AuthLink: HTTP.Interface {}

extension AdyenA2AContracts.API.Ideal.Profile.AuthLink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "a2aissuer-api/v1/ideal/profile/auth-link"
        HTTP.Body.json(AdyenA2AContracts.API.Ideal.Profile.AuthLink.Request.Create.self)
    }
}

extension AdyenA2AContracts.API.Ideal.Profile.AuthLink {
    public enum Request {}
}

extension AdyenA2AContracts.API.Ideal.Profile.AuthLink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String

        public init(accountHolderId: String) {
            self.accountHolderId = accountHolderId
        }
    }
}
