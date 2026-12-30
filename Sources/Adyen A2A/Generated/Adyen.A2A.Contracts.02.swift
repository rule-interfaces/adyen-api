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
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenA2AContracts.API.Ideal.Profile.Authenticate.RequestValues.CallAsFunction) async throws(Adyen.A2A.Failure) -> Adyen.A2A.IdealAuthenticateResponse
        }
    }
}

extension AdyenA2AContracts.API.Ideal.Profile.Authenticate: HTTP.Interface {}

extension AdyenA2AContracts.API.Ideal.Profile.Authenticate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "a2aissuer-api/v1/ideal/profile/authenticate"
        HTTP.Body.json(AdyenA2AContracts.API.Ideal.Profile.Authenticate.RequestValues.CallAsFunction.self)
    }
}

extension AdyenA2AContracts.API.Ideal.Profile.Authenticate {
    public enum RequestValues {}
}

extension AdyenA2AContracts.API.Ideal.Profile.Authenticate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        public var payload: String

        public init(accountHolderId: String, payload: String) {
            self.accountHolderId = accountHolderId
            self.payload = payload
        }
    }
}
