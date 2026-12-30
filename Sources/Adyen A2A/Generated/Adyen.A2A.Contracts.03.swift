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
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenA2AContracts.API.Ideal.Profile.Register.RequestValues.CallAsFunction) async throws(Adyen.A2A.Failure) -> Adyen.A2A.ProfileRegistrationResponse
        }
    }
}

extension AdyenA2AContracts.API.Ideal.Profile.Register: HTTP.Interface {}

extension AdyenA2AContracts.API.Ideal.Profile.Register.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "a2aissuer-api/v1/ideal/profile/register"
        HTTP.Body.json(AdyenA2AContracts.API.Ideal.Profile.Register.RequestValues.CallAsFunction.self)
    }
}

extension AdyenA2AContracts.API.Ideal.Profile.Register {
    public enum RequestValues {}
}

extension AdyenA2AContracts.API.Ideal.Profile.Register.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        @Named("paymentInstrumentIds")
        public var paymentInstrumentIds: [String]

        public init(accountHolderId: String, paymentInstrumentIds: [String]) {
            self.accountHolderId = accountHolderId
            self.paymentInstrumentIds = paymentInstrumentIds
        }
    }
}
